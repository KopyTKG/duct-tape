# duct-tape

[Claude Code](https://claude.com/claude-code) skills for committing, pushing, releasing, breaking things and quick hacks.

| Skill | Run | What it does |
|---|---|---|
| [commit](skills/commit/SKILL.md) | `/commit`, or Claude picks it up | Runs checks and commits in logical groups, in the repository's message style, on a branch rather than a protected one. No AI attribution. |
| [push](skills/push/SKILL.md) | `/push` | Commits if needed, syncs with the remote and pushes. Asks before pushing to a protected branch or force-pushing. |
| [release](skills/release/SKILL.md) | `/release [version]` | From a clean protected branch: changelog, version files, tag, and linked issues. Waits for approval before publishing. |
| [ugabuga](skills/ugabuga/SKILL.md) | `/ugabuga [what to test]` | Four test passes: developer (low), ape user (low), developer (high), ape user (high). Reports what broke, then asks what to fix. |
| [redneck](skills/redneck/SKILL.md) | `/redneck [task]` | Fastest hack that works, with every shortcut marked. Safety rules still apply. |

## Protected branch

`commit`, `push` and `release` protect the remote's default branch, whatever it is called. Override it by saying so:

| Override | Example | Lasts |
|---|---|---|
| Work on the protected branch | `/commit on Live`, `/push to Live` | this run |
| Protect other branches | `/commit protect Live and dev` | saved in the repository's git config (`ducttape.protected`) |
| Start from another branch | `/commit from dev` | this run |

Force-pushes are always confirmed.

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
