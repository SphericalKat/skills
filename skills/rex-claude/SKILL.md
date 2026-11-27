---
name: rex-claude
description: Launch Claude Code in a new Rex pane to implement issues or tasks. Use when asked to open a Rex pane for Claude Code, hand off implementation to Claude in Rex, or run /rex-claude.
---

Open a new Rex pane to the right of the current pane and launch an interactive Claude Code session to implement the requested work.

## Procedure

1. Identify the target repository root, a short pane label (for example `claude-model-picker`), and the task or GitHub issue numbers to implement.
2. Write the prompt for Claude Code to a temporary file so quotes, backticks, and `$` pass without shell expansion. Include:
   - Fetch `origin/main` (or the repository default branch) and create a feature branch, unless the repository `AGENTS.md` specifies direct commits.
   - Read every referenced GitHub issue with `gh issue view <n> --json title,body,labels,comments` (including any Agent Brief comments).
   - Reference existing plans, ADRs, or files by path or URL instead of duplicating their contents.
   - Implement the work in dependency order and run the repository verification commands (lint, typecheck, build, and tests).
   - Commit with Conventional Commits and open a pull request closing the referenced issues, unless the repository `AGENTS.md` specifies otherwise.
3. Run the bundled launch script from this skill directory:
   ```sh
   bash scripts/launch.sh "<label>" "<prompt-file>" "<repo-root>"
   ```
   The script splits the current pane (`-b "$REX_BLOCK"`) to the right (`--split=right`), sets `-c <repo-root>`, keeps the pane open on exit (`--keep-open`), labels the pane, and runs `claude "<prompt>"`.
4. Confirm the command exits 0 and returns JSON containing `block_ids`.

## Exceptions

If the user asks for another layout (such as a new tab, split below, or another session) or if `scripts/launch.sh` fails, use the `rex` skill to inspect the server state and run the adjusted `rex` command.

## Completion

Report the new Rex block ID, pane label, working directory, and the scope given to Claude Code.
