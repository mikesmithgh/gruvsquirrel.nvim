-- See https://github.com/neovim/neovim/blob/master/runtime/syntax/diff.vim

---@param c GruvsquirrelColors
return function(c)
  return {
    diffAdded = { fg = c.green0 },
    diffFile = { fg = c.green0 },
    diffNewFile = { fg = c.green0 },
    diffComment = { fg = c.gray0, italic = true },
    diffChanged = { fg = c.blue4 },
    diffSubname = { fg = c.blue4 },
    diffLine = { fg = c.blue4 },
    diffOnly = { fg = c.purple0 },
    diffIdentical = { fg = c.purple0 },
    diffDiffer = { fg = c.purple0 },
    diffBDiffer = { fg = c.purple0 },
    diffIsA = { fg = c.purple0 },
    diffNoEOL = { fg = c.purple0 },
    diffCommon = { fg = c.purple0 },
    diffIndexLine = { fg = c.purple0 },
    diffRemoved = { fg = c.red2 },
    diffOldFile = { fg = c.red2 },
  }
end
