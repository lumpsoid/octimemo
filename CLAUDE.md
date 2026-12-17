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
opens the databases, then assigns `Deps.current` (`lib/deps.dart`: the IO
borders `notes`, `settings`, `copyText`, `files` and the clock `now`, all
required) and loads the settings before `bootstrap`, so the first frame has
the right theme. Only abstractions go in `Deps`. A page reads
`Deps.current` once in `initState` to build what it owns and passes that to
its widgets by constructor; widgets never touch `Deps`. Tests call
`useFakeDeps()` from `test/helpers/fakes.dart`.

- `lib/io/` — the IO borders, plain request/response with no streams:
  `NotesStore` (`loadNewest`, `loadOlderThan`, `save` = insert-or-replace,
  `delete`, `insertAll`) with `SqfliteNotesStore` over the sqflite `notes` table; `FilesIo` (system
  picker + file read/write); `CopyText` (clipboard, a function type). A failed
  write fails its future; the store keeps no in-memory copy, so whoever shows
  notes holds them and updates after a write succeeds. `SettingsStore`
  (`load`, `save`) holds string values by key in its own `settings.db`; it
  knows nothing about the keys. Fakes for tests live in
  `test/helpers/fakes.dart`; sqflite itself is tested in memory via
  `sqflite_common_ffi`.
- `lib/models/` — `Note`, one file per model.
- `lib/notes_overview` — the notes screen, functional core / imperative
  shell. The rule: **the controller sequences, the pure module decides.**
  - `models/` (pure: no IO, no clock, no async): `OverviewState`, one
    immutable value for the whole screen, with transition methods
    (`loadedNewest`, `withSaved`, `withRemoved`, `editing`, `withQuery`, `back`, …)
    and derived getters (`canPop`, `visibleNotes`), never stored. `InputMode`
    is sealed (`Composing` | `Editing(noteId)`); `NoteFilters` holds at most
    one `QueryFilter` and one `DateFilter`; decisions come back as sealed
    values (`submission(now)` → `Submission`). When a controller method needs
    a real `if` about notes, move it here as a sealed outcome.
  - `core/notes_codec.dart` (pure): export format, filename and import dedup.
  - `controller/`: `OverviewController` owns one
    `ValueNotifier<OverviewState>` and the IO borders; each method runs IO
    and a transition and returns a sealed `OverviewOutcome`. State changes
    only after the IO succeeds; a failed IO call (`on Exception`) is logged,
    leaves state as it was and returns `ActionFailed`. Exception: `delete`
    removes the note synchronously (a dismissed `Dismissible` must leave the
    tree at once) and restores it if the store fails.
  - Loading is paged: `load` shows the newest `newestPageSize` notes, then
    loads the older ones behind them; `OverviewState.load` (sealed
    `NotesLoad`) tracks it, and the list shows a row above the oldest note
    until they arrive. Anything needing every note (export, import) awaits
    that load first. Read `_current` after an `await`, never in the same
    expression (`_current = _current.x(await …)` applies `x` to a stale
    state).
  - Export and import run on their own page (`view/transfer_page.dart`),
    pushed from the options sheet with the overview controller.
    `TransferController` sequences one transfer and publishes a sealed
    `TransferStep` (waiting for older notes, file dialog, importing, a
    result with counts, a failure); the notes stay the overview
    controller's (`everyNote`, `importNotes`). Leaving the page stops the
    transfer before its next step.
  - `view/`: the page builds the controller from `Deps.current` in
    `initState`, disposes it, and passes it plus a `ReportOutcome` callback
    to widgets by constructor. `_report` is the only place outcomes become
    UI (l10n snackbars, undo action). No effect stream: widgets that need
    to react to a change (input field text and focus, search animation)
    listen to `controller.state`; rebuilds use `SelectedBuilder`
    (`lib/common/`) to select only what they show.
- Note ids are generated client-side from a `now` passed in
  (`Note.create(body:, now:)`, microseconds); undo takes back the last
  delete or edit (`OverviewState.lastChange`); a deleted note comes back
  under its own id, so it returns to its place. Export format and import dedup are pure, in
  `lib/notes_overview/core/notes_codec.dart` (versioned; legacy files
  without `version` still import).
- `lib/settings` — the settings, the same split. `Settings` (pure, one
  immutable value) parses the stored strings at construction, each value
  falling back to its default alone, and every default is how the app
  behaved before settings existed. Enums are stored by name: renaming a
  value resets it. A new setting is a field, a key, a `with…` method and
  a row on `SettingsPage`. `SettingsController` lives in `App` above
  `MaterialApp` (theme, locale); a change shows after its save succeeds,
  and changes are chained. Pages pass `settings.state` down by
  constructor; widgets select what they use with `SelectedBuilder`.

Localization: ARB files in `lib/l10n/arb/` (template `app_en.arb`); generated
`app_localizations*.dart` are committed in `lib/l10n/`. Access strings via
`context.l10n`. Every locale carries every key; a new key goes into all of them
(`flutter pub get` reports any locale left untranslated).

## Known state

- `flutter analyze` is clean (no issues); keep it that way.
- CI (`.github/workflows/main.yaml`, Very Good workflows) runs on pushes and
  PRs to `master` and `release/**`: format, analyze (infos fail it), tests, coverage >= 85%
  excluding generated `lib/l10n/`, cspell on Markdown (project words in
  `.github/cspell.json`).
- CI pins Flutter `3.47.9`, the local SDK. Newer SDKs deprecate
  `package:flutter/material.dart` for `material_ui`; bump the pin on purpose,
  together with that migration, never implicitly. The pin appears in
  `main.yaml` and twice in `release.yaml`; bump all three together.

## Launcher icon

The icon is a sumi-ink octopus holding a brush, an adaptive icon whose two
layers are SVGs in `android/app/src/<set>/launcher_icon/` (`background.svg`
paper, `foreground.svg` ink and seal, both on the 108x108dp canvas). Every
flavour has its own pair, marked so a screenshot alone tells the build:
production (`main`) cream paper and red octopus seal, staging blue paper and
blue `S` seal, development dark indigo paper, pale ink and a `D` seal. The
adaptive-icon XML lives only in `main`; flavours override just the bitmaps.
The look depends on SVG filters that VectorDrawable can't express, so the
layers ship as webp: edit an SVG, then run
`android/app/render_launcher_icons.sh` (needs chromium and ImageMagick) to
regenerate every source set's `mipmap-*` bitmaps and
`ic_launcher-playstore.png`. The themed-icon layer is its own
`monochrome.svg`: the foreground with the seal's glyph cut out, because
Android reads only its alpha and a painted glyph would fill in. Keep it in
step with `foreground.svg`. Keep the drawing inside the 66dp safe zone.

## Releasing

Pushing a tag `vX.Y.Z` runs `.github/workflows/release.yaml`. It checks that
the tag matches the pubspec `version` and sits on `master` or a
`release/X.Y` branch, then reruns the gate, builds one signed production
APK per ABI (`octimemo-X.Y.Z-{armeabi-v7a,arm64-v8a,x86_64}.apk`) and opens
a **draft** release with them, a `SHA256SUMS` file and notes from `.github/scripts/release_notes.sh` (the feat, fix, perf and
breaking commits since the previous tag). Review the draft, then publish it.

1. On a branch, set `version: X.Y.Z` in `pubspec.yaml` and commit it
   (`chore(release): X.Y.Z`); land it on `master` as usual.
2. `git tag -a vX.Y.Z -m vX.Y.Z master && git push origin vX.Y.Z`.

The Android versionCode comes from the version and the ABI,
`(major*10000 + minor*100 + patch)*10 + abi` with abi 1 (arm32), 2 (arm64),
4 (x86_64), so the `+N` part of the pubspec version is ignored and minor
and patch stay below 100. Each ABI is a separate `--target-platform` build,
not `--split-per-abi`: Flutter's split build uses `abi*1000 + versionCode`,
which collides across versions once the base reaches 1000.

Release branches are for patches only, when `master` already holds work
that should not ship: `git switch -c release/X.Y vX.Y.0`, land the fix
there (cherry-pick it from `master`, or fix there and merge back into
`master`), bump to `X.Y.1` and tag on that branch. Without that need, tag
`master` and skip the branch.

Signing uses four repo secrets, read by `android/app/build.gradle` via the
`ANDROID_KEYSTORE_*` env vars: `ANDROID_KEYSTORE_BASE64` (the `.jks`,
base64), `ANDROID_KEYSTORE_ALIAS`, `ANDROID_KEYSTORE_PASSWORD`,
`ANDROID_KEYSTORE_PRIVATE_KEY_PASSWORD`.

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
