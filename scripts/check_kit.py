"""Check the kit before it ships. Runs on every push (GitHub Actions) and locally:

    python scripts/check_kit.py

1. Skills: valid YAML header, name equal to the folder, description within
   the claude.ai limit (200 characters).
2. Plugin: plugin.json and marketplace.json are valid and agree.
3. Claude chat ZIPs: each one holds exactly the current skill files.
4. Links: every relative link and image in the Markdown points to a file
   that exists, and every #anchor to a heading that exists.

Needs PyYAML (pip install pyyaml). Exit code 1 lists every failure.
"""
import json
import pathlib
import re
import sys
import zipfile

import yaml

ROOT = pathlib.Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "scripts"))
import build_chat_zips  # noqa: E402

DESCRIPTION_LIMIT = 200  # claude.ai help center; the API allows 1,024
NAME_RE = re.compile(r"^[a-z0-9]+(-[a-z0-9]+)*$")
RESERVED = ("anthropic", "claude")

errors = []


def fail(where, what):
    errors.append(f"{where}: {what}")


def rel(path):
    return path.relative_to(ROOT).as_posix()


# 1. Skills -------------------------------------------------------------------
def check_skills():
    skills = build_chat_zips.skills()
    if not skills:
        fail("skills/", "no skill found")
    for skill in skills:
        where = rel(skill / "SKILL.md")
        text = (skill / "SKILL.md").read_text(encoding="utf-8")
        parts = text.split("---", 2)
        if not text.startswith("---") or len(parts) < 3:
            fail(where, "no YAML header between --- lines")
            continue
        try:
            head = yaml.safe_load(parts[1])
        except yaml.YAMLError as exc:
            fail(where, f"YAML header does not parse: {exc}")
            continue
        if not isinstance(head, dict):
            fail(where, "YAML header is not a mapping")
            continue
        name = head.get("name")
        desc = head.get("description")
        if name != skill.name:
            fail(where, f"name {name!r} differs from folder {skill.name!r}")
        if not isinstance(name, str) or not NAME_RE.match(name) or len(name) > 64:
            fail(where, "name must be lowercase words joined by hyphens, 64 characters at most")
        elif any(word in name for word in RESERVED):
            fail(where, f"name {name!r} uses a reserved word")
        if not isinstance(desc, str) or not desc.strip():
            fail(where, "description missing")
        else:
            if len(desc) > DESCRIPTION_LIMIT:
                fail(where, f"description has {len(desc)} characters (limit {DESCRIPTION_LIMIT})")
            if "<" in desc or ">" in desc:
                fail(where, "description must not contain < or >")
    return len(skills)


# 2. Plugin -------------------------------------------------------------------
def load_json(path):
    try:
        return json.loads(path.read_text(encoding="utf-8"))
    except (OSError, json.JSONDecodeError) as exc:
        fail(rel(path), f"not valid JSON: {exc}")
        return None


def check_plugin():
    plugin = load_json(ROOT / ".claude-plugin" / "plugin.json")
    market = load_json(ROOT / ".claude-plugin" / "marketplace.json")
    if plugin is None or market is None:
        return
    for key in ("name", "version", "description"):
        if not plugin.get(key):
            fail(".claude-plugin/plugin.json", f"{key} missing")
    if not re.match(r"^\d+\.\d+\.\d+$", str(plugin.get("version", ""))):
        fail(".claude-plugin/plugin.json", "version is not MAJOR.MINOR.PATCH")
    entries = market.get("plugins") or []
    mine = [p for p in entries if p.get("name") == plugin.get("name")]
    if not mine:
        fail(".claude-plugin/marketplace.json", f"no plugin named {plugin.get('name')!r}")
    for entry in mine:
        source = entry.get("source")
        if isinstance(source, str) and not (ROOT / source).resolve().is_dir():
            fail(".claude-plugin/marketplace.json", f"source {source!r} is not a folder")


# 3. Claude chat ZIPs ---------------------------------------------------------
def check_zips():
    for skill in build_chat_zips.skills():
        target = build_chat_zips.OUT / f"{skill.name}.zip"
        where = rel(target)
        if not target.is_file():
            fail(where, "missing; run python scripts/build_chat_zips.py")
            continue
        expected = {arc: build_chat_zips.content(src) for src, arc in build_chat_zips.entries(skill)}
        with zipfile.ZipFile(target) as zf:
            found = {name: zf.read(name) for name in zf.namelist()}
        stale = sorted(n for n in expected if found.get(n) != expected[n])
        extra = sorted(set(found) - set(expected))
        if stale or extra:
            fail(where, "out of date; run python scripts/build_chat_zips.py"
                 + (f" (changed or missing: {', '.join(stale)})" if stale else "")
                 + (f" (not in the repository: {', '.join(extra)})" if extra else ""))


# 4. Links --------------------------------------------------------------------
LINK_RE = re.compile(r"!?\[[^\]]*\]\(([^)\s]+)(?:\s+\"[^\"]*\")?\)|(?:src|href)=\"([^\"]+)\"")
FENCE_RE = re.compile(r"^(```|~~~).*?^\1", re.S | re.M)
CODE_RE = re.compile(r"`[^`\n]*`")


def anchors(path, cache={}):
    if path not in cache:
        found = set()
        text = FENCE_RE.sub("", path.read_text(encoding="utf-8"))
        for line in text.splitlines():
            m = re.match(r"^#{1,6}\s+(.*?)\s*#*\s*$", line)
            if m:
                slug = re.sub(r"[^\w\- ]", "", m.group(1).lower()).replace(" ", "-")
                base, n = slug, 1
                while slug in found:
                    slug, n = f"{base}-{n}", n + 1
                found.add(slug)
        cache[path] = found
    return cache[path]


def check_links():
    files = sorted(p for p in ROOT.rglob("*.md") if ".git" not in p.parts)
    count = 0
    for md in files:
        text = CODE_RE.sub("", FENCE_RE.sub("", md.read_text(encoding="utf-8")))
        for m in LINK_RE.finditer(text):
            target = m.group(1) or m.group(2)
            if re.match(r"^[a-z][a-z0-9+.-]*:", target, re.I) or "<" in target or "${" in target:
                continue  # web link, mail, or a placeholder the agent fills
            count += 1
            path_part, _, anchor = target.partition("#")
            dest = (md.parent / path_part).resolve() if path_part else md
            if not dest.exists():
                fail(rel(md), f"link to {target!r}: file not found")
            elif anchor and dest.suffix == ".md" and anchor.lower() not in anchors(dest):
                fail(rel(md), f"link to {target!r}: no heading for #{anchor}")
    return len(files), count


def main():
    n_skills = check_skills()
    check_plugin()
    check_zips()
    n_md, n_links = check_links()
    if errors:
        print(f"{len(errors)} problem(s):")
        for line in errors:
            print(f"  - {line}")
        return 1
    print(f"OK: {n_skills} skills, plugin manifest, {n_skills} chat ZIPs, "
          f"{n_links} links in {n_md} Markdown files.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
