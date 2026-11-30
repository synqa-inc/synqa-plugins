# Contributing a plugin

This repository is the plugin catalog for Synqa Labs. You can propose a new plugin or an update by pull request.

## What we accept at first

Only code-free plugins. That means themes, icon sets and languages. A plugin may contain JSON, images and text. Nothing in it may run or load code.

Allowed file types: `.json`, `.md`, `.txt`, `.png`, `.jpg`, `.webp` and `.svg`. An SVG must have no script tags and no links to other sites. Each file must be under 1 MB. A whole plugin must be under 5 MB.

## Files every plugin needs

Put your plugin in its own folder, `plugins/<id>/`. The folder name is the plugin id. Use lowercase letters, digits and hyphens.

- `synqa-plugin.json`: the plugin manifest. Set `manifestVersion` to `2` and `execution` to `data`. Include the `id`, `name`, `version`, `publisher`, a supported app version range in `engines.orca`, and the bundled files under `contributes`. See the [theme](plugins/midnight-theme/synqa-plugin.json), [icon](plugins/minimal-icons/synqa-plugin.json), and [syntax](plugins/systemd/synqa-plugin.json) examples.
- `LICENSE`: the license of your plugin.
- `NOTICE`: names every author and every source you used, with their licenses.

Names and ids that start with `synqa` belong only to the publisher `synqa-inc`. Pick another name.

## The `listed.json` entry

Add your plugin to `listed.json` in the same pull request:

```json
{
  "version": 1,
  "plugins": [
    {
      "id": "my-theme",
      "publisher": "my-name",
      "path": "plugins/my-theme",
      "version": "1.0.0",
      "reviewer": "pending",
      "date": "2026-01-31"
    }
  ]
}
```

The `id`, `publisher` and `version` must match your `synqa-plugin.json`. The `path` is always `plugins/<id>`. Write `pending` for `reviewer`. A Synqa reviewer fills in the review record.

## How a pull request goes

1. Fork this repository and make a branch.
2. Add your folder and your `listed.json` entry.
3. Sign off every commit (see below).
4. Open a pull request. A maintainer reviews the changes before starting checks from a fork. Fix anything the checks report.
5. A Synqa reviewer reads your plugin and may ask for changes. After reading it, a maintainer may also add the `ai-review` label, which posts an AI-generated comment. It is advice only: it never approves or blocks anything.
6. After review and passing checks, a maintainer can merge the submission. To publish the plugin in Marketplace, a maintainer adds a release entry to [synqa-catalog.json](synqa-catalog.json) with its version, the commit containing the plugin, and its content hash. The submission record in `listed.json` is used for review.

Nothing is merged without review.

## Sign-off

Every commit must carry a `Signed-off-by:` line. Add it with `git commit -s`.

> **Draft wording. A lawyer will review this text before it is final.**
>
> By adding a `Signed-off-by:` line, you state that you wrote the plugin or have the right to submit it, and that you agree Synqa may copy and redistribute the plugin, unchanged, under the license in its `LICENSE` file.

## Updates

To update a plugin, change its folder and raise `version` in both `synqa-plugin.json` and `listed.json`. Open a pull request. It is reviewed like a new plugin.

A plugin id and its publisher never change once people have installed it.

## Removal

Use the [issue forms](https://github.com/synqa-inc/synqa-plugins/issues/new/choose) for removal requests, ordinary bugs, or feature requests. A maintainer removes the Marketplace catalog entry and updates the plugin folder and its submission or import record as needed. Report security problems privately using [SECURITY.md](SECURITY.md).
