local themes = {
  flexoki = {
    ansi = { '#282726', '#d0aa34', '#94a352', '#d88147', '#55afa5', '#978cc7', '#55afa5', '#cecdc3' },
    bright_black = '#797872',
    background = '#100F0F',
    foreground = '#CECDC3',
  },
  
  monokai = {
    -- eza requests blue and bold blue for folders. Both use Sioyek's yellow.
    ansi = { '#3e3d32', '#f92672', '#a6e22e', '#fd971f', '#e6db74', '#a264f3', '#66d9ef', '#ffffff' },
    bright_black = '#939292',
    background = '#100c0c',
    foreground = '#ffffff',
  },

  slate = {
    ansi = { '#3e4552', '#debc60', '#aebc6c', '#dfa172', '#78bab3', '#aba2da', '#78bab3', '#f8f9fa' },
    bright_black = '#9a9da1',
    background = '#282C34',
    foreground = '#F8F9FA',
  },

  tokyo_dracula = {
    ansi = { '#32364b', '#f4fba1', '#70fb93', '#ffc586', '#a0edfd', '#c9a6fa', '#a0edfd', '#ffffff' },
    bright_black = '#98989d',
    background = '#1a1b26',
    foreground = '#ffffff',
  },

  gray_5 = {
    background = '#201912',
    foreground = '#E8DFD2',
    cursor_bg = '#E8DFD2',
    cursor_fg = '#201912',
    cursor_border = '#E8DFD2',
    selection_bg = '#3A2E25',
    selection_fg = '#FFFFFF',
    ansi = {
      '#201912',
      '#E37A73',
      '#A7BF6A',
      '#E0BE68',
      '#80B8C4',
      '#BFA0E0',
      '#80B8C4',
      '#E8DFD2',
    },
    brights = {
      '#3A2E25',
      '#E37A73',
      '#A7BF6A',
      '#E0BE68',
      '#80B8C4',
      '#BFA0E0',
      '#80B8C4',
      '#FFF6E8',
    },
  },

  gruvbox_light = {
    ansi = { '#bdae93', '#af4c0b', '#4b724d', '#886115', '#396d70', '#91506e', '#536961', '#000000' },
    bright_black = '#716c5a',
    background = '#fbf1c7',
    foreground = '#000000',
  },

  catppuccin_latte = {
    ansi = { '#ccd0da', '#bd3944', '#2e731f', '#8b574c', '#1954c9', '#702fc4', '#036991', '#000000' },
    bright_black = '#6c6c6e',
    background = '#eff1f5',
    foreground = '#000000',
  },

  white = {
    ansi = { '#ccd0da', '#bd3944', '#348323', '#9e6356', '#1954c9', '#702fc4', '#0377a5', '#000000' },
    bright_black = '#737373',
    background = '#ffffff',
    foreground = '#000000',
  }
}

-- Build tab styling once for every preset, including shell-only windows.
for name, colors in pairs(themes) do
  if not colors.brights then
    colors.brights = { colors.bright_black }
    for i = 2, 8 do colors.brights[i] = colors.ansi[i] end
    colors.bright_black = nil
  end
  themes[name] = require('tab_colors').with_tabs(colors)
end
return themes
