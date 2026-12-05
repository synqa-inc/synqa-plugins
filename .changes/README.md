# Change notes

Every pull request that changes what users or contributors see adds one small file here. A release turns these notes into the next section of `CHANGELOG.md`. So nobody edits `CHANGELOG.md` by hand, and two pull requests never clash over it.

## Write one

Create `.changes/<short-name>.md`, named in lowercase with dashes, for example `.changes/new-dark-theme.md`:

```markdown
---
type: feature
---

Adds the Nightfall theme to the catalog.
```

- `type`: `fix` (something broken now works), `feature` (something new) or `breaking` (people must change something to keep working).
- The text: one or two plain sentences a user or contributor would understand.

Pull requests that only change documentation don't need a note. Outside contributors submitting a plugin don't write one: the maintainer who adds the plugin's release entry to `synqa-catalog.json` adds the note. Several changes in one pull request can share a note or get one each.

Each plugin keeps its own version in its `synqa-plugin.json`; these notes are about the catalog and its checks as a whole.
