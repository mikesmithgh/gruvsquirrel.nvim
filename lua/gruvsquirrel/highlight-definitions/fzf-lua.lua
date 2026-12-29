-- See https://github.com/ibhagwan/fzf-lua/blob/main/lua/fzf-lua/init.lua

-- TODO: add highlights for the following groups
-- FzfLuaBackdrop
-- FzfLuaPreviewTitle
-- FzfLuaHeaderBind
-- FzfLuaHeaderText
-- FzfLuaBufId
-- FzfLuaBufNr
-- FzfLuaBufLineNr
-- FzfLuaBufFlagCur
-- FzfLuaBufFlagAlt
-- FzfLuaTabTitle
-- FzfLuaTabMarker
-- FzfLuaDirIcon
-- FzfLuaDirPart
-- FzfLuaFilePart
-- FzfLuaLivePrompt
-- FzfLuaLiveSym
-- FzfLuaFzfNormal
-- FzfLuaFzfCursorLine
-- FzfLuaFzfMatch
-- FzfLuaFzfBorder
-- FzfLuaFzfScrollbar
-- FzfLuaFzfSeparator
-- FzfLuaFzfGutter
-- FzfLuaFzfHeader
-- FzfLuaFzfInfo
-- FzfLuaFzfPointer
-- FzfLuaFzfMarker
-- FzfLuaFzfSpinner
-- FzfLuaFzfPrompt
-- FzfLuaFzfQuery

---@param c GruvsquirrelColors
return function(c)
  return {
    FzfLuaPreviewNormal = { fg = c.light0, bg = c.dark0 },
    FzfLuaNormal = { fg = c.light0, bg = c.dark6 },
    FzfLuaHelpNormal = { fg = c.light0, bg = c.dark6 },
    FzfLuaPreviewBorder = { fg = c.gray1, bg = c.dark0 },
    FzfLuaHelpBorder = { fg = c.gray1, bg = c.dark6 },
    FzfLuaBorder = { fg = c.gray1, bg = c.dark6 },
    FzfLuaScrollBorderEmpty = { fg = c.gray1, bg = c.dark6 },
    FzfLuaScrollBorderFull = { fg = c.gray1, bg = c.dark6 },
    FzfLuaCursorLine = { bg = c.dark1, ctermfg = 'white' }, -- ctermfg is a hack, see https://github.com/neovim/neovim/issues/9800
    FzfLuaCursorLineNr = { fg = c.yellow0, bg = c.dark1 },
    FzfLuaCursor = { reverse = true },
    FzfLuaSearch = { fg = c.dark0, bg = c.yellow0 },
    FzfLuaScrollFloatEmpty = { bg = c.blue3 },
    FzfLuaScrollFloatFull = { bg = c.dark3 },
    FzfLuaTitle = { fg = c.dark6, bg = c.gray1, bold = true },
    FzfLuaTitleFlags = { fg = c.dark1, bg = c.gray1, bold = true, italic = true },
    FzfLuaBufName = { fg = c.purple0 },
    FzfLuaPathLineNr = { fg = c.green0 },
    FzfLuaPathColNr = { fg = c.blue4 },
  }
end
