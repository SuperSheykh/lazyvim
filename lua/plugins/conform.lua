return {
  "stevearc/conform.nvim",
  dependencies = {
    "williamboman/mason.nvim",
  },
  event = "BufReadPre",
  opts = {
    formatters_by_ft = {
      lua = { "stylua" },
      -- Conform will run multiple formatters sequentially
      python = { "isort", "black" },
      -- You can customize some of the format options for the filetype (:help conform.format)
      rust = { "rustfmt", lsp_format = "fallback" },
      -- Conform will run the first available formatter
      javascript = { "prettierd", stop_after_first = true },
      typescript = { "prettierd" },
    },
    -- Format on save
    format_on_save = {
      timeout_ms = 500,
      lsp_format = "fallback",
    },
  },
}
