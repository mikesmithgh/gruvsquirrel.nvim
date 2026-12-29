---@param c GruvsquirrelColors
return function(c)
  return {
    UndotreeNode = { fg = c.yellow0, bold = true },
    UndotreeNodeCurrent = { fg = c.blue0 },
    UndotreeHead = { fg = c.blue0 },
    UndotreeHelpKey = { fg = c.green0 },
    UndotreeTimeStamp = { fg = c.green0 },
    UndotreeFirstNode = { fg = c.green0 },
    UndotreeBranch = { fg = c.purple0 },
    UndotreeSeq = { fg = c.gray0, italic = true },
    UndotreeHelp = { fg = c.gray0, italic = true },
    UndotreeNext = { fg = c.yellow0 },
    UndotreeHelpTitle = { fg = c.yellow0 },
    UndotreeSavedSmall = { fg = c.red0, bold = true },
    UndotreeSavedBig = { fg = c.light2, bold = true, reverse = true },
  }
end
