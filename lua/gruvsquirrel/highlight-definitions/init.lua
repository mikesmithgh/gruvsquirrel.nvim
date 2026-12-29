local M = {
  attributes = function()
    local c = require('gruvsquirrel.colors').get()
    local all_attributes = {}
    local runtime_files =
      vim.api.nvim_get_runtime_file('lua/gruvsquirrel/highlight-definitions/*.lua', true)
    local prefix = 'gruvsquirrel.highlight-definitions.'
    for _, path in pairs(runtime_files) do
      local name = vim.fn.fnamemodify(path, ':t:r') -- :t => filename :r => no file extension
      if name ~= 'init' then
        local success, result = pcall(function()
          return vim.tbl_extend('force', all_attributes, require(prefix .. name)(c))
        end)
        if success then
          all_attributes = result
        else
          vim.notify(
            ('gruvsquirrel.nvim: failed to load highlights for %s: %s'):format(name, result),
            vim.log.levels.ERROR,
            {}
          )
        end
      end
    end
    return all_attributes
  end,
}

return M
