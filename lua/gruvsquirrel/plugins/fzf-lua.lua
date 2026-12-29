local string_util = require('gruvsquirrel.util.string')
local M = {}

M.fzf_colors = function(...)
  local c = require('gruvsquirrel.colors').get(...)
  local colors = {
    ['fg'] = 'regular',
    ['preview-fg'] = 'regular',
    ['bg'] = 'regular',
    ['preview-bg'] = 'regular',
    ['hl'] = 'regular',
    ['fg+'] = 'regular',
    ['bg+'] = 'regular',
    ['gutter'] = 'regular',
    ['hl+'] = 'regular',
    ['query'] = 'regular',
    ['disabled'] = 'regular',
    ['info'] = 'regular',
    ['border'] = 'regular',
    ['separator'] = 'regular',
    ['scrollbar'] = 'regular',
    ['label'] = 'regular',
    ['preview-label'] = 'regular',
    ['prompt'] = 'regular',
    ['pointer'] = 'regular',
    ['marker'] = 'regular',
    ['spinner'] = 'regular',
    ['header'] = 'regular',
  }
  if next(c) == nil then
    return colors
  end
  colors = {
    ['fg'] = c.light0,
    ['preview-fg'] = c.light0,
    ['bg'] = c.dark6,
    ['preview-bg'] = c.dark0,
    ['hl'] = c.green7 .. ':bold:reverse',
    ['fg+'] = c.gray4 .. ':bold',
    ['bg+'] = c.dark2,
    ['gutter'] = c.dark6,
    ['hl+'] = c.yellow0 .. ':bold:reverse',
    ['query'] = c.light0 .. ':bold',
    ['disabled'] = c.gray0 .. ':regular',
    ['info'] = c.green0,
    ['border'] = c.gray1,
    ['separator'] = c.gray1,
    ['scrollbar'] = c.gray1,
    ['label'] = c.gray1 .. ':reverse:bold',
    ['preview-label'] = c.gray1 .. ':bold',
    ['prompt'] = c.blue0,
    ['pointer'] = c.red0 .. ':bold',
    ['marker'] = c.purple0 .. ':bold',
    ['spinner'] = c.green0 .. ':bold',
    ['header'] = c.gray0,
  }
  return colors
end

M.fzf_colors_str = function(...)
  local fzf_colors = M.fzf_colors(...)
  if type(fzf_colors) == 'string' then
    return 'bg:red'
  end
  local fzf_colors_str = ''
  for k, v in pairs(fzf_colors) do
    fzf_colors_str = fzf_colors_str .. k .. ':' .. v .. ','
  end
  return fzf_colors_str:sub(1, -2) -- remove last trailing comma
end

-- wrapper method for fzf-lua
-- set highlight overrides but allow user continue providing overrides
M.setup = function(o)
  require('gruvsquirrel.autocmd').enable_autocmd_fzflua_defaults()
  local opts = type(o) == 'table' and vim.tbl_deep_extend('force', {}, o) or {}
  if string_util.endswith(vim.g.colors_name, 'squirrel') then
    opts.fzf_colors = function()
      -- wrap in function to avoid passing arguments
      return M.fzf_colors()
    end
  end
  opts.previewers = opts.previewers or {}
  opts.previewers.bat = {
    new = function(preview_opts, ...)
      if string_util.endswith(vim.g.colors_name, 'squirrel') then
        preview_opts.theme = vim.g.colors_name
      end
      return require('fzf-lua.previewer.fzf').bat:new(preview_opts, ...)
    end,
  }
  opts.previewers.bat_async = {
    new = function(preview_opts, ...)
      if string_util.endswith(vim.g.colors_name, 'squirrel') then
        preview_opts.theme = vim.g.colors_name
      end
      return require('fzf-lua.previewer.fzf').bat_async:new(preview_opts, ...)
    end,
  }
  require('fzf-lua').setup(opts)
end

return M
