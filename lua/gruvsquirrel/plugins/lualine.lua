---@param name string colorscheme name
---@param normal_bg string palette color of the normal mode section
return function(name, normal_bg)
  local c = require('gruvsquirrel.colors').get(name)

  local function mode(bg)
    return {
      a = { bg = bg, fg = c.dark0, gui = 'bold' },
      b = { bg = c.dark2, fg = c.gray4 },
      c = { bg = c.dark6, fg = c.gray0 },
    }
  end

  return {
    normal = mode(c[normal_bg]),
    insert = mode(c.blue4),
    visual = mode(c.orange0),
    replace = mode(c.red0),
    command = mode(c.green0),
    inactive = {
      a = { bg = c.dark2, fg = c.gray4, gui = 'bold,italic' },
      b = { bg = c.dark2, fg = c.gray4, gui = 'italic' },
      c = { bg = c.dark6, fg = c.gray0, gui = 'italic' },
    },
  }
end
