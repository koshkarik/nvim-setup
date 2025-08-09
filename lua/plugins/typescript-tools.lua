return {
  "pmizio/typescript-tools.nvim",
  enabled = false,
  event = { "BufReadPre", "BufNewFile" },
  dependencies = { "nvim-lua/plenary.nvim" },
  opts = {
    -- Здесь можно указать дополнительные опции, если нужно
    settings = {
      -- Например, включить автозакрытие JSX-тегов:
      jsx_close_tag = {
        enable = true,
        filetypes = { "javascriptreact", "typescriptreact" },
      },
    },
  },
}

