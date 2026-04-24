-- weztty — Ghostty-style rounded pill tab bar for WezTerm
--
-- Usage:
--   local weztty = wezterm.plugin.require("https://github.com/mayurj747/weztty")
--   weztty.apply_to_config(config)
--
-- Optional colour overrides:
--   weztty.apply_to_config(config, {
--     colors = {
--       bar_bg      = "#16161e",
--       active_bg   = "#2f3549",
--       active_fg   = "#c0caf5",
--       inactive_fg = "#737aa2",
--     }
--   })

local wezterm = require("wezterm")

local M = {}

-- Default colors (Tokyo Night)
M.default_colors = {
  bar_bg      = "#16161e",
  active_bg   = "#2f3549",
  active_fg   = "#c0caf5",
  inactive_fg = "#737aa2",
}

-- U+E0B6 = left rounded cap   U+E0B4 = right rounded cap  (Nerd Font PUA)
-- Trick: foreground of cap char = tab fill color, background = bar color,
-- so the glyph "fills" the rounded corner in the tab's own color.

local function register_format_tab_title(colors)
  wezterm.on("format-tab-title", function(tab, tabs, panes, cfg, hover, max_width)
    local index    = tostring(tab.tab_index + 1)   -- display as 1-based
    local title    = tab.active_pane.title
    local shortcut = " \u{2318}" .. index           -- ⌘N

    if tab.is_active then
      -- Rounded pill: 2 outer gap spaces + 2 caps + 2 inner padding spaces
      local budget = max_width - 6 - #shortcut
      if budget > 0 and #title > budget then
        title = title:sub(1, budget - 1) .. "\u{2026}"
      end
      return {
        { Background = { Color = colors.bar_bg } },
        { Foreground = { Color = colors.bar_bg } },
        { Text = "  " },                              -- outer left gap
        { Foreground = { Color = colors.active_bg } },
        { Text = "\u{e0b6}" },                        -- left rounded cap
        { Background = { Color = colors.active_bg } },
        { Foreground = { Color = colors.active_fg } },
        { Text = " " .. title .. shortcut .. " " },
        { Background = { Color = colors.bar_bg } },
        { Foreground = { Color = colors.active_bg } },
        { Text = "\u{e0b4}" },                        -- right rounded cap
        { Foreground = { Color = colors.bar_bg } },
        { Text = "  " },                              -- outer right gap
      }
    else
      -- Borderless: muted text directly on bar background, no caps
      local budget = max_width - 6 - #shortcut
      if budget > 0 and #title > budget then
        title = title:sub(1, budget - 1) .. "\u{2026}"
      end
      return {
        { Background = { Color = colors.bar_bg } },
        { Foreground = { Color = colors.inactive_fg } },
        { Text = "   " .. title .. shortcut .. "   " },
      }
    end
  end)
end

-- Apply all tab bar styling to the given config table.
-- Call this after creating your config but before returning it.
function M.apply_to_config(config, opts)
  local colors = (opts and opts.colors)
    and setmetatable(opts.colors, { __index = M.default_colors })
    or  M.default_colors

  -- Retro tab bar is required for format-tab-title to have full control.
  config.use_fancy_tab_bar = false

  -- Merge tab_bar colors into config.colors without clobbering other color keys.
  config.colors = config.colors or {}
  config.colors.tab_bar = {
    background    = colors.bar_bg,
    new_tab       = { bg_color = colors.bar_bg,    fg_color = colors.inactive_fg },
    new_tab_hover = { bg_color = colors.active_bg, fg_color = colors.active_fg   },
  }

  register_format_tab_title(colors)
end

return M
