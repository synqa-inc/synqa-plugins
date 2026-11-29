# Synqa Marketplace

This is the public plugin catalog for Synqa Labs. It contains editor and terminal themes, a file icon set, and syntax highlighting for selected file types.

## Install a plugin

In Synqa Labs, open **Settings → Plugins**, type the plugin’s name in **Search plugins**, and select **Install**. If a confirmation appears, review it and select **Install** again. Each release in [synqa-catalog.json](synqa-catalog.json) is pinned to a Git commit and a content hash.

## What the plugins can access

Synqa Labs reads the bundled files listed below and applies them to its interface or editor. The syntax plugins use the text of matching files that you open, and the icon theme uses file names and extensions to choose icons. Every plugin has an empty permissions list. The plugins write no files, run no commands or plugin code, make no network requests, and send no telemetry. Synqa Labs downloads the catalog and plugin files from this repository on GitHub.

| Plugin | Version | What Synqa Labs reads and uses |
| --- | --- | --- |
| [Dusk & Ember Themes](plugins/dusk-ember/) | 1.1.0 | Bundled editor and terminal color definitions. |
| [Midnight](plugins/midnight-theme/) | 2.1.1 | Bundled editor color definitions. |
| [Minimal Icons](plugins/minimal-icons/) | 2.1.0 | Bundled file icon mappings and SVGs, plus file names and extensions for icon selection. |
| [OLED](plugins/oled-theme/) | 1.1.1 | Bundled editor and terminal color definitions. |
| [systemd Unit Files](plugins/systemd/) | 1.0.0 | Bundled syntax rules and the contents of supported systemd and Podman Quadlet files you open. |
| [Taxi Timesheets Syntax](plugins/taxi/) | 1.0.0 | Bundled syntax rules and the contents of `.tks` files you open. |

## Contribute and report problems

See [CONTRIBUTING.md](CONTRIBUTING.md) to propose a plugin. Report security problems privately using the steps in [SECURITY.md](SECURITY.md).

Synqa's own files here (the catalog, import record, checks, and documentation) are under the [MIT license](LICENSE). Each plugin folder has its own license and notices.
