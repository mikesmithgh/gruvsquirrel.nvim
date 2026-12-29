-- See https://github.com/neovim/neovim/blob/master/runtime/syntax/gitcommit.vim

---@param c GruvsquirrelColors
return function(c)
  return {
    gitcommitHash = { fg = c.blue0 },
    gitcommitBlank = { fg = c.dark0, bg = c.red0, bold = true },
    gitcommitHeader = { fg = c.green0 },
    gitcommitDiscardedArrow = { fg = c.gray0, italic = true },
    gitcommitSelectedArrow = { fg = c.gray0, italic = true },
    gitcommitUnmergedArrow = { fg = c.gray0, italic = true },
    gitcommitArrow = { fg = c.gray0, italic = true },
    gitcommitOnBranch = { fg = c.gray0, italic = true },
    gitcommitComment = { fg = c.gray0, italic = true },
    gitcommitNoChanges = { fg = c.blue4 },
    gitcommitNoBranch = { fg = c.orange0 },
    gitcommitBranch = { fg = c.purple0 },
    gitcommitDiscardedType = { fg = c.red0 },
    gitcommitUnmergedType = { fg = c.red0 },
    gitcommitType = { fg = c.red0 },
    gitcommitSelectedType = { fg = c.red0 },
    gitcommitTrailerToken = { fg = c.red0 },
    gitcommitSummary = { fg = c.red0 },
    gitcommitUntrackedFile = { fg = c.blue0, underline = true },
    gitcommitFile = { fg = c.blue0, underline = true },
    gitcommitDiscardedFile = { fg = c.blue0, underline = true },
    gitcommitSelectedFile = { fg = c.blue0, underline = true },
    gitcommitUnmergedFile = { fg = c.blue0, underline = true },
  }
end
