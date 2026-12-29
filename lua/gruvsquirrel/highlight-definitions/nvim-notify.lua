-- See https://github.com/rcarriga/nvim-notify/blob/master/lua/notify/config/highlights.lua

---@param c GruvsquirrelColors
return function(c)
  return {
    NotifyBackground = { fg = c.light0, bg = c.dark6 },
    NotifyDEBUGBody = { fg = c.light0, bg = c.dark6 },
    NotifyERRORBody = { fg = c.light0, bg = c.dark6 },
    NotifyINFOBody = { fg = c.light0, bg = c.dark6 },
    NotifyTRACEBody = { fg = c.light0, bg = c.dark6 },
    NotifyWARNBody = { fg = c.light0, bg = c.dark6 },
    NotifyERRORBorder = { fg = c.red3, bg = c.dark6 },
    NotifyERRORIcon = { fg = c.red0, bg = c.dark6 },
    NotifyERRORTitle = { fg = c.red0, bg = c.dark6 },
    NotifyINFOBorder = { fg = c.green1, bg = c.dark6 },
    NotifyINFOIcon = { fg = c.green0, bg = c.dark6 },
    NotifyINFOTitle = { fg = c.green0, bg = c.dark6 },
    NotifyLogTime = { fg = c.gray0, bg = c.dark6, italic = true },
    NotifyLogTitle = { fg = c.orange0, bg = c.dark6 },
    NotifyTRACEBorder = { fg = c.purple4, bg = c.dark6 },
    NotifyTRACEIcon = { fg = c.purple0, bg = c.dark6 },
    NotifyTRACETitle = { fg = c.purple0, bg = c.dark6 },
    NotifyWARNBorder = { fg = c.orange4, bg = c.dark6 },
    NotifyWARNIcon = { fg = c.orange0, bg = c.dark6 },
    NotifyWARNTitle = { fg = c.orange0, bg = c.dark6 },
    NotifyDEBUGBorder = { fg = c.dark3, bg = c.dark6 },
    NotifyDEBUGIcon = { fg = c.gray4, bg = c.dark6 },
    NotifyDEBUGTitle = { fg = c.gray4, bg = c.dark6 },
  }
end
