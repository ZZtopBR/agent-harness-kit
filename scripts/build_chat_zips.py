"""Build the Claude chat packages: one ZIP per skill, ready for
claude.ai -> Customize -> Skills -> Upload a skill.

The kickstart package also carries the templates and AGENTS.md, because a
skill uploaded to chat cannot see the rest of this repository.

Run from the repository root:  python scripts/build_chat_zips.py
"""
import pathlib
import zipfile

ROOT = pathlib.Path(__file__).resolve().parent.parent
OUT = ROOT / "chat"
FIXED_TIME = (2026, 1, 1, 0, 0, 0)  # same bytes on every build
TEXT = {".md", ".txt", ".json", ".py", ".yml", ".yaml"}


def content(src):
    """File bytes, with LF line endings for text, so a build on Windows gives the same ZIP."""
    data = src.read_bytes()
    return data.replace(b"\r\n", b"\n") if src.suffix in TEXT else data


def add(zf, src, arcname):
    info = zipfile.ZipInfo(arcname, FIXED_TIME)
    info.compress_type = zipfile.ZIP_DEFLATED
    info.external_attr = 0o644 << 16
    zf.writestr(info, content(src))


def skills():
    """Skill folders, in a fixed order."""
    return [s for s in sorted((ROOT / "skills").iterdir()) if (s / "SKILL.md").is_file()]


def entries(skill):
    """(file on disk, name inside the ZIP) for one skill package."""
    for f in sorted(p for p in skill.rglob("*") if p.is_file()):
        yield f, f"{skill.name}/{f.relative_to(skill).as_posix()}"
    if skill.name == "harness-kickstart":
        for f in sorted(p for p in (ROOT / "templates").rglob("*") if p.is_file()):
            yield f, f"{skill.name}/templates/{f.relative_to(ROOT / 'templates').as_posix()}"
        yield ROOT / "AGENTS.md", f"{skill.name}/AGENTS.md"


def main():
    OUT.mkdir(exist_ok=True)
    for skill in skills():
        target = OUT / f"{skill.name}.zip"
        with zipfile.ZipFile(target, "w") as zf:
            for src, arcname in entries(skill):
                add(zf, src, arcname)
        print(target.relative_to(ROOT))


if __name__ == "__main__":
    main()
