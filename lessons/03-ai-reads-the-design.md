# Lesson 3: Make the AI read the design file, not a screenshot of it

## What you learn
How to have an agent read a design file as data (frames, names, components) and report where the build differs from the specification.

## Why it works
A screenshot hides names and structure. Read as data, one design file with 911 screens was mapped; 630 badly named screens were renamed, and a count in the specification (3) turned out to be 6 in the design.

## Step by step
1. Export or read the design through its API or a plugin, as a list: page, frame name, size, components used.
2. Ask the agent for an inventory first. No opinions yet.
3. Ask it to compare the inventory with the written specification and list only the differences.
4. Fix names in the design before building: the build will inherit them.

## Template to copy
```markdown
| Screen in spec | Frame in design | Difference |
|----------------|-----------------|------------|
| Onboarding (3 steps) | Onboarding/Step 1..6 | spec says 3, design has 6 |
```
Tool: https://github.com/ZZtopBR/figma-mapper

---
Part of [agent-harness-kit](https://github.com/ZZtopBR/agent-harness-kit) (MIT). Built at TrustForge Solutions: https://t-forge.net
Video for this lesson: _link goes here when the video is published_
