local M = {}

local function pre_flight_check() -- should this be healthcheck?
  if vim.fn.has('nvim-0.9') == 0 then
    vim.notify_once('gruvsquirrel.nvim: you must use neovim 0.9 or higher')
    return false
  end
  return true
end

M.setup = function(_)
  pre_flight_check()
end

M.load = function(colors_name)
  if not colors_name then
    colors_name = 'gruvsquirrel'
  end
  if vim.g.colors_name then
    vim.cmd('hi clear')
  end

  -- vim.o.background = 'dark' -- TODO: change if I ever add a light variant
  vim.o.termguicolors = true
  vim.g.colors_name = colors_name

  local highlight_definitions = require('gruvsquirrel.highlight-definitions').attributes()

  -- add highlights
  for group, options in pairs(highlight_definitions) do
    local _, err = pcall(vim.api.nvim_set_hl, 0, group, options)
    if err then
      local warn_msg = {
        gruvsquirrel_error = {
          msg = 'error setting highlight',
          group = group,
          options = options,
          error = err,
        },
      }
      vim.notify(vim.inspect(warn_msg), vim.log.levels.WARN, {})
    end
  end

  -- add terminal colors
  require('gruvsquirrel.terminal_colors').setup()
end

require('gruvsquirrel.autocmd').setup()
-- TODO: add a flag for dev utilities
-- dev stuff
require('gruvsquirrel.dev').setup()
return M
