-- highlight groups defined in LazyVim https://www.lazyvim.org/plugins/ui#alpha-nvim

---@param c GruvsquirrelColors
return function(c)
  return {
    AlphaHeader = { fg = c.green0 },
    AlphaFooter = { fg = c.gray0, italic = true },
    AlphaButtons = { fg = c.blue4 },
    AlphaShortcut = { fg = c.orange1 },
    AlphaHeaderLabel = { fg = c.orange1 },
  }
end
