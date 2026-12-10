# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

octimemo is a single-screen Flutter (Android-first) memo app: an always-visible
input field, swipe-to-edit / swipe-to-delete with undo, filtering by search query
and creation date, JSON export/import, sqlite persistence. Scaffolded from Very
Good CLI.

## Commands

Flutter is the machine install; ignore `flake.nix`.

```sh
flutter pub get                                   # also regenerates lib/l10n (generate: true)
flutter analyze                                   # very_good_analysis 6.0.0 rules
flutter test                                      # app tests
flutter test test/path/to/file_test.dart --plain-name '<test name>'   # single test
flutter run --flavor development -t lib/main_development.dart
flutter build apk --release --flavor production -t lib/main_production.dart
```

Flavors (`development`, `staging`, `production`) are Android product flavors;
each has its own `lib/main_<flavor>.dart` entry point, so `--flavor` and `-t`
must match.

## Architecture

One app package, no local packages, no service locator. Each `main_*.dart`
opens the database, then assigns `Deps.current` (`lib/deps.dart`: the IO
borders `notes`, `copyText`, `files` and the clock `now`, all required)
before `bootstrap`. Only abstractions go in `Deps`. A page reads
`Deps.current` once in `initState` to build what it owns and passes that to
its widgets by constructor; widgets never touch `Deps`. Tests call
`useFakeDeps()` from `test/helpers/fakes.dart`.

- `lib/io/` — the IO borders, plain request/response with no streams:
  `NotesStore` (`loadAll`, `save` = insert-or-replace, `delete`, `insertAll`)
  with `SqfliteNotesStore` over the sqflite `notes` table; `FilesIo` (system
  picker + file read/write); `CopyText` (clipboard, a function type). A failed
  write fails its future; the store keeps no in-memory copy, so whoever shows
  notes holds them and updates after a write succeeds. Fakes for tests live in
  `test/helpers/fakes.dart`; sqflite itself is tested in memory via
  `sqflite_common_ffi`.
- `lib/models/` — `Note`, one file per model.
- `lib/notes_overview` — the only feature. `NotesOverviewViewModel` (created and
  disposed by the page, not bloc despite `bloc_test` in dev deps) exposes state as
  `ValueNotifier`s and one-shot UI side effects as a broadcast
  `Stream<NotesOverviewEffect?>` (snackbars, focus, filling the input). The
  page listens to that stream in `_processEffect`; widgets rebuild via the
  helpers in `lib/common/` (`multi_builder`, `composed_builder`,
  `selected_builder`). Filtering is a set of `NoteFilter`s (`QueryFilter`,
  `DateFilter`) in `FilterManager`, applied client-side to the full list.
- Note ids are generated client-side from a `now` passed in
  (`Note.create(body:, now:)`, microseconds); undo re-inserts the deleted
  note with `rotateId(now)`. Export format and import dedup are pure, in
  `lib/notes_overview/core/notes_codec.dart` (versioned; legacy files
  without `version` still import).

Localization: ARB files in `lib/l10n/arb/` (template `app_en.arb`); generated
`app_localizations*.dart` are committed in `lib/l10n/`. Access strings via
`context.l10n`. Some view-model messages are still hard-coded English.

## Known state

- `flutter analyze` is not clean: it reports pre-existing infos (long lines,
  `unique_notification.dart`, pubspec ordering). Add no new ones; `test/` is
  clean.
- Until the overview controller lands, `NotesOverviewViewModel` re-reads the
  whole store after every write, and write failures in it are not caught.
- `.github/workflows/main.yaml` triggers on `main`, but the branch is `master`,
  so CI does not run.

## Repo overrides

<!-- agent-kit:rules begin. Written by /repo-rules from agent-kit/conventions/agent-rules.md; edit it there, not here. Put repo-specific exceptions under "## Repo overrides" outside this block. -->
## Agent rules

These rules apply to every agent working in this repo. A rule under
**Repo overrides** elsewhere in this file wins over this block.

### Code

Follow @CODE-PRINCIPLES.md. Project-specific rules (stack, layout, gates)
live in this file, outside this block.

### Commits

[Conventional Commits](https://www.conventionalcommits.org/en/v1.0.0/):
`<type>(<scope>): <subject>`.

- **type**: `feat`, `fix`, `refactor`, `perf`, `test`, `docs`, `build`, `ci`,
  `chore`, `revert`.
- **scope**: the module or feature touched, lower-case. Leave it out when the
  change has no single home.
- **subject**: imperative, lower-case, no trailing period, 72 characters at
  most.
- **body**: why, not what. Rationale, design decisions and gotchas go here,
  where they travel with the code.
- **breaking**: `!` after the scope and a `BREAKING CHANGE: <what>` footer.
- One logical change per commit, with its gate green.

### Branches

- Never commit to `master` directly. Start each piece of work on a new
  branch cut from an up-to-date `master`, named `<type>/<slug>`
  (`feat/offline-sync`, `fix/empty-queue`).
- To land, rebase first, re-run the full gate on the rebased branch, then
  merge with a merge commit:

  ```sh
  git rebase master
  # full gate, green
  git switch master && git merge --no-ff <branch> && git branch -d <branch>
  ```

- No squash merges, no fast-forward merges. Never push or force-push unless
  asked.

### Scratch

Logs, drafts, commit-message files and throwaway scripts go in
`$(agent-store --scratch)`: a directory per worktree, outside the repo.
Never in the repo (no `.scratch/`) and never in `/tmp`. It is swept daily,
so anything worth keeping belongs in a commit, a plan or this file.

### Tasks

Tasks live in the `agent-store` store, outside the repo, so they can't be
committed by mistake. Never put a plan, task list or handoff in the repo.

- A track of work is one **meta task** `<track>-meta`, plus one **task** per
  unit of work, `<track>-<NN>-<slug>` (`sync-03-conflict-ui`).
- `agent-store <name>` prints a plan's path, `agent-store --list --name-prefix
  <track>-` lists a track, and `agent-store <name> --append` adds stdin to the
  end of a plan.
- Read the meta task first. It is an index: open a task only when its
  "Open it for:" line says it holds what you need.
- **Starting a task:** set its Status to `in progress` and point the meta's
  **Active task** at it.
- **Finishing a task:** tick its acceptance criteria, add a Log line with
  the commit shas, set Status to `done (<date>)`. In the meta, update its
  Tasks entry with a one-line result and "Open it for:", copy leftovers into
  **Follow-ups** tagged `(<NN>)`, and move **Active task** on.
- A decision that crosses tasks goes in the meta's **Cross-task decisions**.
  A decision local to one task stays in that task.
- Durable facts (rationale, gotchas, API shape) go in commit bodies or this
  file, not only in a plan. When the track is finished, archive every task
  and then the meta: `agent-store --archive <name>`.

Meta task (`<track>-meta`):

```markdown
# Meta: <track title>

**Context:** <why this track exists, in a paragraph>

Index only. Each task lives in its own plan (`agent-store <name>`).
Only decisions that cross tasks are kept here.

**Active task:** <NN-slug, or none and why>

## References
- <design plan, fixture, external repo, doc> - <path or plan name>

## Cross-task decisions
- <decision> - <why> (<who decided, date> if the user did)

## Tasks
1. `<track>-01-<slug>` - **todo | in progress | done (<date>) | deferred (<why>)**.
   <one-line result once done>
   Open it for: <what only that plan holds>

## Not planned yet
<work the track will need later; add a task when it starts>

## Follow-ups
Open items left by finished tasks. Each names its source task.
- (<NN>) <item>
```

Task (`<track>-<NN>-<slug>`):

```markdown
# Task <NN>: <title>
Meta: `<track>-meta` · Status: **todo | in progress | done (<date>)** · Commits: <shas>

## Why
<what made this task necessary: the finding, bug or decision behind it>

## Goal
<the outcome, not steps>

## Decided
- <decision local to this task> - <why>

## Open (decide first)
- <question to settle before coding; move it to Decided once answered>

## Acceptance criteria
- [ ] <a concrete check: a test, a command and its output, an observed behaviour>

## Non-goals
<what this task leaves to which other task>

## Log
- <date>: <sha> <subject>; <what was learned>
```
<!-- agent-kit:rules end -->
