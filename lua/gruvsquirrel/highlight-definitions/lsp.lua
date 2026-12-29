-- See https://github.com/neovim/neovim/blob/master/runtime/doc/lsp.txt

---@param c GruvsquirrelColors
return function(c)
  return {
    LspCodeLens = { fg = c.light0, bg = c.dark6, italic = true },
    LspCodeLensSeparator = { fg = c.light0, bg = c.dark6, italic = true },
    LspSignatureActiveParameter = { fg = c.green0, bold = true },
    LspReferenceWrite = { bg = c.dark3, bold = true },
    LspReferenceRead = { bg = c.dark3, bold = true },
    LspReferenceText = { bg = c.dark3, bold = true },
    LspInlayHint = { fg = c.gray1, bg = c.dark5, italic = true },
  }
end
