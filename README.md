# duct-tape

[Claude Code](https://claude.com/claude-code) skills for committing, pushing, merging, reviewing, releasing, breaking things and quick hacks, plus a Jira ticket workflow and linked code docs.

| Skill | Run | What it does |
|---|---|---|
| [commit](skills/commit/SKILL.md) | `/commit`, or Claude picks it up | Runs checks and commits in logical groups, in the repository's message style, on a branch rather than a protected one. In a Jira repo: the ticket key as prefix and the note marked `COMMITED`. No AI attribution. |
| [push](skills/push/SKILL.md) | `/push` | Commits if needed, syncs with the remote and pushes. Asks before pushing to a protected branch or force-pushing. |
| [merge](skills/merge/SKILL.md) | `/merge <source> [into <target>]` | Updates both branches from the remote, then merges with a merge commit. Asks before merging into a protected branch, stops on conflicts, offers to delete the source. Never pushes. |
| [review](skills/review/SKILL.md) | `/review [instructions]` | Fresh-eyes review of the branch since it left its source, plus uncommitted changes, by a subagent with no session context. Bugs, leftovers, missing tests or docs by severity; asks which to fix. |
| [release](skills/release/SKILL.md) | `/release [version]` | From a clean protected branch: changelog, version files, tag, and linked issues. In a repo with a "Releases" section in `project.md`: RCs and releases with patch / release notes and store text. Waits for approval before publishing. |
| [rc](skills/rc/SKILL.md) | `/rc` | Shortcut for `/release rc`: the next release candidate, in a repo with a "Releases" section in `project.md`. |
| [ugabuga](skills/ugabuga/SKILL.md) | `/ugabuga [what to test]` | Four test passes: developer (low), ape user (low), developer (high), ape user (high). Reports what broke, then asks what to fix. |
| [fullreview](skills/fullreview/SKILL.md) | `/fullreview [focus]` | Refreshes the `mentor` docs for the changed files, then `review`, then the four `ugabuga` passes on the whole app, changed areas first, each pass in its own subagent. Tries to reproduce the review findings; one merged report with stale docs flagged, then asks what to fix. |
| [redneck](skills/redneck/SKILL.md) | `/redneck [task]` | Fastest hack that works, with every shortcut marked. Safety rules still apply. |
| [jira-init](skills/jira-init/SKILL.md) | `/jira-init [path]`, or Claude picks it up | Marks a repo's work folder for Jira XML and ticket notes, and makes git ignore it. |
| [jira-intake](skills/jira-intake/SKILL.md) | `/jira-intake KEY`, or Claude picks it up | Jira RSS XML to an Obsidian note with estimate, plan and overlap table; stops for approval. |
| [jira-start](skills/jira-start/SKILL.md) | `/jira-start KEY`, or Claude picks it up | After approval: fresh main branch, then the ticket's branch. |
| [jira-manual-test](skills/jira-manual-test/SKILL.md) | `/jira-manual-test KEY`, or Claude picks it up | The UI checks the dev must do by hand: route, component, steps, expected result. |
| [jira-status](skills/jira-status/SKILL.md) | `/jira-status`, or Claude picks it up | Where every ticket stands and what waits for the dev. |
| [mentor](skills/mentor/SKILL.md) | `/mentor [path]`, or Claude picks it up | Linked code docs for any app: a page per file, uses / used-by graph, folder indexes. Asks only what the code cannot answer. |

## Protected branch

`commit`, `push`, `merge` and `release` protect the remote's default branch, whatever it is called. Override it by saying so:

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

Keep the clone where it is: the links point into it, and the Jira skills and `mentor` read `Task.md`, `scripts/`, `templates/` and `guides/` from it. If you move it, delete the old links and run the script again.

Start a new Claude Code session to pick them up. Because they are symlinks, edits and `git pull` apply without reinstalling.

To remove one, delete its link, for example `rm ~/.claude/skills/redneck`.

### Per project (subtree, shared with a team)

For the Jira workflow in a team repo, pull the repository in as a subtree so everyone gets the same version:

```bash
git subtree add --prefix=duct-tape https://github.com/KopyTKG/duct-tape.git Live --squash
mkdir -p .claude/skills                          # relative links, so they work in every clone
for s in duct-tape/skills/*; do ln -s "../../$s" ".claude/skills/$(basename "$s")"; done
cp duct-tape/templates/project.md project.md     # set toolchain_dir: duct-tape
cat duct-tape/templates/CLAUDE.snippet.md >> CLAUDE.md   # set <TOOLCHAIN_DIR> to duct-tape
```

Update with `git subtree pull --prefix=duct-tape https://github.com/KopyTKG/duct-tape.git Live --squash`. Without symlinks (for example on Windows), copy `skills/*` into `.claude/skills/` instead.

## Jira toolchain

The `jira-*` skills take Jira tickets from an RSS XML export to a committed branch, tracking progress in Obsidian notes. `Task.md` is the workflow contract they follow. Each repo that uses them needs a `project.md` (work folder, branch rules, build commands); the skills offer to create it from `templates/project.md` on first use. They find this repository through `toolchain_dir` in `project.md`, the env var `AI_TOOLCHAIN_DIR`, or their own symlink.

| Path | Purpose |
|------|---------|
| `Task.md` | The workflow rules Claude must follow (read this first) |
| `templates/ticket-note.md` | Obsidian note skeleton for one ticket |
| `templates/project.md` | Fill-in sheet with the facts about the consuming repo |
| `templates/CLAUDE.snippet.md` | Lines to add to the consuming repo's (or `~/.claude/`) `CLAUDE.md` |
| `scripts/xml2note.py` | Jira RSS XML to a note with `state: NEW` |
| `scripts/state.py` | List, get or set the `state` of notes |
| `guides/release-notes.md` | Guide for patch notes (= RC, for the devkits) and release notes (group the patches; store "What's new" text) |
| `templates/release-notes-*.md` | Skeletons for patch (RC) notes and release notes |
| `scripts/notes_check.py` | Checks and fixes the character counts of store-text blocks |

On a ticket:

1. In the repo: `/jira-init PATH` (or `--here`) marks the work folder, the home of the issue XML and notes. It writes `work_dir` in `project.md` and makes git ignore the folder (`.git/info/exclude` or `.gitignore`). Fill in the rest of `project.md`.
2. Put the Jira XML into that folder.
3. `/jira-intake KEY` (parses the XML, estimates, plans, stops for your approval) → `/jira-start KEY` → code → `/jira-manual-test KEY` → `/commit` (in a Jira repo it prefixes the key and marks the note `COMMITED`) → on the main branch, `/rc` or `/release X.Y.Z` when a patch or release is due (only if the repo opted in). `/jira-status` shows the overview.
4. Without the skills: `python3 <duct-tape>/scripts/xml2note.py work/PROJ-123.xml`.

Flow: XML → note (`NEW`) → estimate (`OPEN`) → plan and overlaps (`PLANNED`) → **dev approves** → fresh main, branch → code (`CODED`) → commit (`COMMITED`) → push on request (`PUSHED`). UI/UX testing is handed to the dev as a manual task in the note.

## Code docs (`/mentor`)

`/mentor [path]` documents a repo in six phases, all run automatically (`scripts/mentor.py` does the deterministic part):

1. **net** - `mentor.py net` parses imports (TS/JS with tsconfig paths and barrel re-exports, Go, Python, C#) into `.mentor/graph.json`: what every file uses and what uses it. Claude adds what a parser cannot see (routes, DI) as manual edges.
2. **struct** - one stub page per source file at `{docs_dir}/<path>.md` (relative to `docs_source_root` if set), with a `state` in the frontmatter. Changing `docs_source_root` later moves the pages and fixes their links.
3. **analyze** - subagents write a one-line summary and an overview, and decide how deep to crawl.
4. **crawl** - line-by-line working notes for the files that need it.
5. **write** - Usage, Implementation and See also for each page.
6. **link** - `mentor.py link` writes the Uses / Used-by block of each page, folder `README.md` indexes and the root index, and checks every link.

Workers run on Haiku and move a page up to Sonnet, then Opus, only when it fails `mentor.py lint` or a spot check.

Page states: `STUB → ANALYZED → CRAWLED → WRITTEN → LINKED`. A rerun continues where it stopped and redoes pages whose source changed. Claude asks the dev only what the code cannot answer; bugs the dev confirms are collected in `.mentor/findings.md`. Settings: the "Docs" section of `project.md`.

## Requirements

- `git` for `commit`, `push`, `merge`, `review`, `release` and the Jira skills.
- `gh` (GitHub) or `glab` (GitLab), authenticated, for linking and closing issues in `release`. Without it, that step is skipped.
- `python3` (stdlib only) for the Jira skills' scripts and `mentor`.

## License

[MIT](LICENSE)
