local wezterm = require("wezterm")

local config = {}

if wezterm.target_triple == "x86_64-pc-windows-msvc" then
  local pwsh = { "pwsh.exe", "-NoLogo" }
  config.launch_menu = {
    { label = "New tab - PowerShell", domain = { DomainName = "local" }, args = pwsh },
  }

  local wsl
  for _, domain in ipairs(wezterm.default_wsl_domains()) do
    if domain.name:find("^WSL:Ubuntu") then
      wsl = domain.name
      break
    end
  end

  if wsl then
    config.default_domain = wsl
    table.insert(config.launch_menu, 1, { label = "New tab - WSL", domain = { DomainName = wsl } })
  else
    config.default_prog = pwsh
  end
  config.font_size = 11
else
  config.font_size = 15
end

config.automatically_reload_config = true
config.front_end = "WebGpu"

config.font = wezterm.font_with_fallback({ "JuliaMono", "Hack Nerd Font" })
config.color_scheme = "Catppuccin Macchiato"
config.default_cursor_style = "SteadyBlock"

config.inactive_pane_hsb = {
  saturation = 0.9,
  brightness = 0.4,
}

config.window_decorations = "TITLE|RESIZE"
config.warn_about_missing_glyphs = false
config.hide_tab_bar_if_only_one_tab = true

-- Left Option = Meta/Alt for terminal apps; Right Option stays as compose
-- so accented characters (Option+E, Option+U, etc.) still work.
config.send_composed_key_when_left_alt_is_pressed = false

config.keys = {
  { key = "Enter", mods = "SHIFT", action = wezterm.action.SendString("\x1b\r") },
}

if wezterm.target_triple == "x86_64-pc-windows-msvc" then
  table.insert(config.keys, { key = "CapsLock", mods = "", action = wezterm.action.SendKey { key = "Escape" } })
end

return config
