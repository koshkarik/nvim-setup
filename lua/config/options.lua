-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

vim.g.autoformat = false

vim.filetype.add({
  pattern = {
    -- Match SQL files starting with 'create or replace function'
    ['.*%.sql'] = function(path, bufnr)
      local first_line = vim.api.nvim_buf_get_lines(bufnr, 0, 1, false)[1] or ""
      if string.find(first_line:lower(), "^create%s+or%s+replace%s+function") then
        return "sql_js"
      end
      return "sql"
    end
  }
})

-- Register the JavaScript parser for your custom filetype
vim.treesitter.language.register('javascript', 'sql_js')

-- Setup for title in ghostty
if vim.fn.getenv("TERM_PROGRAM") == "ghostty" then
  vim.opt.title = true
  vim.opt.titlestring = "%{fnamemodify(getcwd(), ':t')}"
end

