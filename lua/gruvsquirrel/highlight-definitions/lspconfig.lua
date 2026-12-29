---@param c GruvsquirrelColors
return function(c)
  return {
    LspInfoBorder = { fg = c.gray1, bg = c.dark6 },
    LspInfoTip = { fg = c.gray0, italic = true },
    LspInfoList = { fg = c.blue0 },
    LspInfoTitle = { fg = c.yellow0 },
    LspInfoFiletype = { fg = c.orange0 },
  }
end
