# weztty

A [WezTerm](https://wezterm.org) plugin that makes your tab bar look like [Ghostty's](https://ghostty.org) — rounded pill-shaped active tab, borderless inactive tabs.

> *WezTerm went to therapy. It has Ghostty issues.*

## Requirements

A [Nerd Font](https://www.nerdfonts.com/) patched font (for the rounded powerline glyphs).
The default color palette is tuned for [Tokyo Night](https://github.com/folke/tokyonight.nvim).

## Installation

```lua
local weztty = wezterm.plugin.require("https://github.com/mbency/weztty")
weztty.apply_to_config(config)
```

## Configuration

All color keys are optional — unset keys fall back to the Tokyo Night defaults.

```lua
weztty.apply_to_config(config, {
  colors = {
    bar_bg      = "#16161e",  -- tab bar background
    active_bg   = "#2f3549",  -- active tab fill
    active_fg   = "#c0caf5",  -- active tab text
    inactive_fg = "#737aa2",  -- inactive tab text
  }
})
```

## Updating

```lua
wezterm.plugin.update_all()
```

Run this in the WezTerm [Debug Overlay](https://wezterm.org/troubleshooting.html) (`CTRL+SHIFT+L` by default).
