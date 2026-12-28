-- Cyberpunk palette on top of LazyVim's default theme
return {
  {
    "folke/tokyonight.nvim",
    opts = {
      style = "night",
      transparent = true,
      on_colors = function(c)
        c.bg_dark = "#0b0714"
        c.bg = "#0b0714"
        c.bg_highlight = "#1c1130"
        c.fg = "#eeffff"
        c.comment = "#8576ad"
        c.blue = "#00e5ff"
        c.cyan = "#0dcdcd"
        c.magenta = "#d57bff"
        c.purple = "#c592ff"
        c.red = "#ff0055"
        c.orange = "#ff4081"
        c.yellow = "#fffc58"
        c.green = "#00ff9c"
      end,
    },
  },
}
