# Lesson 8: The AI audits what was really delivered

## What you learn
How to use an agent to compare what a specification promised with what actually exists in the servers and the code.

## Why it works
No person reads the specification, the task board, the servers and the repositories in one sitting. An agent can. In one audit it found the database in use differed from the specification in six services.

## Step by step
1. Give read-only access to the four sources: specification, task board, servers, repositories.
2. Ask for an inventory of each one separately, with where each fact was read.
3. Ask for a difference table: promised, found, evidence.
4. Every line carries its evidence (file, command output, link). No evidence, no line.
5. The human decides what each difference means. The agent does not judge intent.
6. Save the table as one status file in the repository (for example `project_status.md`), dated, with an owner for every open line. Update it every time the audit runs.
7. Tell every teammate's agent to read that file before it starts work. Everyone, and every agent, starts from the same picture.

## Template to copy
```markdown
| Item | Specification says | Found | Evidence |
|------|--------------------|-------|----------|
| orders service database | PostgreSQL | MongoDB | config/orders.yaml line 12 |
```

The status file every teammate's agent reads:
```markdown
# Project status (updated 2026-12-08)
| Item | Status | Owner | Evidence | Updated |
|------|--------|-------|----------|---------|
| report screen | never built | Ana | no route /reports in the front end | 2026-12-08 |
| e-mail alerts | wrong | Bruno | sends on create, spec says on approve | 2026-12-08 |
```

Line for each person's agent instructions: `Before any task, read project_status.md and tell me which open line my task belongs to.`

---
Part of [agent-harness-kit](https://github.com/ZZtopBR/agent-harness-kit) (MIT). Built at TrustForge Solutions: https://t-forge.net
Video for this lesson: https://x.com/trustforgesol/status/2130407031156707659
