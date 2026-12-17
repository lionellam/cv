# CV website — instructions for Codex and other coding agents

**Before doing anything else, read [CLAUDE.md](CLAUDE.md) in full and follow it.** It holds the rules for this project. They apply to every coding agent, not only Claude. It's the only copy: change a rule there, not here.

## The rules that matter most

These are in `CLAUDE.md`, and are repeated here because breaking one is hard to undo:

- **Commit and push only when the owner asks.** Each approval covers one commit. A push updates the live website.
- **This repository is public,** and files in it can be opened on the website. Don't add personal details beyond what's already published.
- **Bump `lastUpdated` in `content.js`** with every CV content change.
- **Leave the untracked `.claude/` folder alone.**
- **Ask before adding or renaming anything in the owner's OneDrive CV folder.**

## Working alongside another agent

The owner uses Claude Code and Codex on the same folder.

- Run `git status -sb` before editing and again before committing, and read a file again before changing it.
- Treat any change you didn't make as the owner's or the other agent's. Don't undo it, overwrite it or include it in a commit without asking.
- Stage files by name, never everything at once.
- Stop only the servers and programs you started.

## Where CLAUDE.md mentions Claude

- "Claude" as the one doing the work means you. Claude Design is a separate product, where the owner keeps the CV's design.
- The design is private. If you can't open it, ask the owner for its pages. Don't rebuild the CV PDF from anything else.
- Sign commits as yourself, not as Claude.
