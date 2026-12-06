# Radial Menu for Omarchy

A radial (pie) take on the Omarchy menu. Menu items sit on a ring around a hub
instead of in a list, and the two menus too big for one ring, **Apps** and
**Install**, open category rings. Pick a category to see its apps.

![Radial menu](docs/root.png)
![Apps category ring](docs/apps.png)

## Features

- Every Omarchy menu and submenu is shown as a ring. Small menus show all their items at once.
- **Apps** groups your installed apps by freedesktop category, gathers AI apps (Claude, ChatGPT, Perplexity, Ollama…) into an AI group by name, and puts web apps in their own group.
- **Pages**: a ring shows up to 10 items at a time. A group with more (Office often has more) gets page dots in the hub; press `PgDn` or click a dot to see the rest. An app that seems to be missing from its group is usually on the next page.
- **Install** uses the same rings: Style, Development, Editor, AI, Gaming and the rest, plus a Packages group (Package and AUR search the full Arch catalogs). Software you already have is dimmed with a ✓ and can't be picked again.
- **Favourites**: pin any app with `Ctrl+P` or from its right-click options. Pins come first in Apps and get a ★; rearrange them with `Ctrl+←`/`Ctrl+→`.
- **Switch, don't relaunch**: apps with a window open get a dot; picking one brings its window forward (`Shift+Enter` starts another copy).
- **Your own commands**: choose *Add command* from a group's options to put a shell command in that group (type it or paste it with `Ctrl+V`, then name it). Its own options edit, rename, run it in a terminal, or remove it.
- **Dock**: right-click an app for *Keep in Dock* / *Remove from Dock* (Omarchy's dock). `omarchy menu summon apps` opens the Apps ring. Add the companion [Radial Dock](https://github.com/JohnnyCopenhaver/omarchy-radial-dock) plugin to make the dock's app grid button and **Super + Alt + Space** open it too.
- **Recent**: right-click an app in Recent to *Forget* it, or Recent itself to *Clear Recent* (`Ctrl+Z` undoes either).
- **Your own groups**: move any app to another group, or make your own groups ("Work", "Streaming"…).
  Moved apps stay put; deleting one of your groups sends its apps back to their usual groups.
- **Shortcuts**: up to three pinned or recent apps sit on the main ring next to Apps.
- **Remembers your place**: each menu reopens on the item you last used (for 12 hours).
- **Type to search**: typing switches to the normal searchable list.
- **Built-in help**: press `?` or `F1` for a cheat-sheet of every key.
- The ring follows your theme's colours.

## Install

```bash
omarchy plugin add https://github.com/JohnnyCopenhaver/omarchy-radial-menu.git --enable
```

The plugin replaces the built-in `omarchy.menu`. `Super+Space`, the Omarchy
button in the bar, and `omarchy menu ...` all open the radial menu, and the
menu definitions and your `~/.config/omarchy/extensions/omarchy-menu.jsonc`
work as before.

To go back to the stock menu:

```bash
omarchy plugin disable jlc.radial-menu
```

### Also try: Radial Dock

[Radial Dock](https://github.com/JohnnyCopenhaver/omarchy-radial-dock) is the
companion plugin for Omarchy's dock. With it, the dock's app grid button and
**Super + Alt + Space** open the radial Apps ring instead of the stock app grid.
It replaces the built-in dock and otherwise works the same:

```bash
omarchy plugin add https://github.com/JohnnyCopenhaver/omarchy-radial-dock.git --enable
```

## Requirements

- Omarchy 4.x with the Quattro shell (tested on Omarchy 4.5).
- No extra packages. The plugin runs the same `omarchy-*` commands as the
  built-in menu. It needs no root access and installs no services.
- It only writes its own state files (see Notes). The one exception is *Keep in Dock* /
  *Remove from Dock*, which change the dock's pins through `omarchy dock pin` / `unpin`.

## Remove

```bash
omarchy plugin remove jlc.radial-menu
```

Removing it brings back the built-in menu. To clear its saved pins and groups as well:

```bash
rm -f ~/.local/state/omarchy/radial-menu-*.json
```

## Keys

| Key | Action |
| --- | --- |
| `←` `→` / mouse wheel | Move around the ring |
| `Enter` / click | Open or run |
| `1`–`9`, `0` | Pick the numbered item |
| `Home` / `End` | First / last item |
| `PgUp` / `PgDn` / dots in the hub | Change page: rings show 10 items per page, and groups with more have dots in the hub |
| `Backspace` / right-click the disc / click the hub | Go back |
| `Ctrl+P` | Pin or unpin a favourite |
| `Ctrl+←` / `Ctrl+→` | Move a favourite earlier or later |
| `Shift+Enter` | Start another copy of an app that's already open |
| Right-click / `Menu` key / `Shift+F10` | Options: pin, move, keep in / remove from Dock, uninstall; rename or delete your groups; add a command to a group; Forget / Clear Recent |
| `Ctrl+X`, then `Enter` / `Ctrl+V` | Move an app: pick it up, choose a group (or **New group**), drop it |
| `Ctrl+N` / `F2` | New group / rename the focused group |
| `Delete` on your group | Delete the group (its apps go back where they were) |
| `Ctrl+Z` | Undo the last delete, remove, Forget or Clear Recent (for 10 seconds) |
| `Delete` on an app | Uninstall it (asks first) |
| `?` / `F1` | Show the key cheat-sheet |
| Type anything | Search |
| `Esc` | Close |

## Notes

- This is a fork of Omarchy's built-in menu plugin (originally Omarchy 4.0.x, kept up to date through 4.5).
  `MenuModel.js` and most of `Menu.qml` come from upstream; the ring UI is
  `RadialMenu.qml`. A large Omarchy update to the built-in menu may need a
  matching update here.
- State is kept in `~/.local/state/omarchy/radial-menu-state.json` (pins, last
  position, your groups and moved apps, your commands) and `radial-menu-usage.json` (recent apps).
- After editing the QML, run `omarchy restart shell`.

## License

MIT. Includes code from [Omarchy](https://github.com/basecamp/omarchy), © 37signals, MIT.
