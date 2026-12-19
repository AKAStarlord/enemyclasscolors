# Enemy Class Colors

A tiny World of Warcraft addon that colors **enemy player** nameplate health bars by their class.

That's all it does. Friendly players, NPCs, nameplate size, text and textures are left exactly as Blizzard draws them. There are no options and nothing to configure.

## Install

1. Download `EnemyClassColors-<version>.zip` from the [latest release](https://github.com/AKAStarlord/enemyclasscolors/releases/latest).
2. Extract it into your `Interface/AddOns/` directory. You should end up with `Interface/AddOns/EnemyClassColors/`.
3. Restart the game.

Use the release zip rather than **Code → Download ZIP**. GitHub's download extracts to a folder named `enemyclasscolors-main`, and WoW won't load the addon until that folder is renamed to `EnemyClassColors`.

## Requirements

- **Blizzard's default nameplates.** Nameplate replacement addons such as Plater draw their own health bars, so disable them.
- Tested on **WoW Forever** (interface 16001).

## How it works

Whenever Blizzard updates a nameplate's health bar color, the addon checks whether the unit is a player you can attack. If so, it repaints the bar using the standard class colors (`RAID_CLASS_COLORS`). It does the same check when a new nameplate appears on screen.

## License

[MIT](LICENSE)
