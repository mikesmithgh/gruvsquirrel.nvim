---@param c GruvsquirrelColors
return function(c)
  return {
    MasonLink = { fg = c.purple0 },
    MasonHighlight = { fg = c.blue0 },
    MasonHeader = { fg = c.dark0, bg = c.yellow0 },
    MasonHeaderSecondary = { fg = c.dark0, bg = c.yellow0 },
    MasonHighlightBlockBoldSecondary = { fg = c.dark0, bg = c.yellow0, bold = true },
    MasonMutedBlock = { bg = c.dark1, ctermfg = 'white' }, -- ctermfg is a hack, see https://github.com/neovim/neovim/issues/9800
    MasonMutedBlockBold = { bg = c.dark1, bold = true },
    MasonHighlightBlock = { bg = c.dark3 },
    MasonHighlightBlockBold = { bg = c.dark3, bold = true },
    MasonError = { fg = c.red0, bold = true },
    MasonNormal = { fg = c.light0, bg = c.dark6 },
    MasonHeading = { bold = true },
    MasonMuted = { fg = c.gray0, italic = true },
    MasonWarning = { fg = c.orange0 },
    MasonHighlightSecondary = { fg = c.orange0 },
    MasonHighlightBlockSecondary = { bg = c.orange0 },
  }
end
