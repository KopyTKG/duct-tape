# duct-tape

[Claude Code](https://claude.com/claude-code) skills for committing, pushing, releasing, breaking things and quick hacks.

| Skill | Run | What it does |
|---|---|---|
| [commit](skills/commit/SKILL.md) | `/commit`, or Claude picks it up | Runs checks and commits in logical groups, in the repository's message style, on a branch rather than main/master. No AI attribution. |
| [push](skills/push/SKILL.md) | `/push` | Commits if needed, syncs with the remote and pushes. Asks before pushing to main/master or force-pushing. |
| [release](skills/release/SKILL.md) | `/release [version]` | From a clean main/master: changelog, version files, tag, and linked issues. Waits for approval before publishing. |
| [ugabuga](skills/ugabuga/SKILL.md) | `/ugabuga [what to test]` | Four test passes: developer (low), ape user (low), developer (high), ape user (high). Reports what broke, then asks what to fix. |
| [redneck](skills/redneck/SKILL.md) | `/redneck [task]` | Fastest hack that works, with every shortcut marked. Safety rules still apply. |

## Install

On Linux, clone the repository and run the install script:

```bash
git clone https://github.com/KopyTKG/duct-tape.git
cd duct-tape
./install.sh
```

It links every skill into `~/.claude/skills` (or `$CLAUDE_CONFIG_DIR/skills`). Pass a directory to install elsewhere, for example `./install.sh path/to/project/.claude/skills`. Existing files and links with the same name are skipped, never overwritten.

Keep the clone where it is: the links point into it. If you move it, delete the old links and run the script again.

Start a new Claude Code session to pick them up. Because they are symlinks, edits and `git pull` apply without reinstalling.

To remove one, delete its link, for example `rm ~/.claude/skills/redneck`.

## Requirements

- `git` for `commit`, `push` and `release`.
- `gh` (GitHub) or `glab` (GitLab), authenticated, for linking and closing issues in `release`. Without it, that step is skipped.

## License

[MIT](LICENSE)
