-- GoLand-like IDE additions on top of LazyVim extras (see config/lazy.lua).
-- Language support (Go, TS, Java, Kotlin, ...) comes from the lang.* extras;
-- this file adds what the extras don't cover plus JetBrains-style keys.

return {
  -- Protocol Buffers LSP (buf)
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        buf_ls = {},
        -- Kotlin: use JetBrains' official kotlin-lsp instead of the
        -- unmaintained fwcd kotlin-language-server (Gradle import kept failing)
        kotlin_language_server = { enabled = false },
        kotlin_lsp = {},
      },
    },
  },
  {
    "mason-org/mason.nvim",
    opts = { ensure_installed = { "buf", "kotlin-lsp" } },
  },
  {
    "nvim-treesitter/nvim-treesitter",
    opts = { ensure_installed = { "proto", "kotlin", "java" } },
  },

  -- jdtls needs Java 25+, newer than the system default java.
  -- Run only jdtls with Homebrew's openjdk (keg-only, so not on PATH).
  {
    "mfussenegger/nvim-jdtls",
    optional = true,
    opts = function(_, opts)
      local java = "/opt/homebrew/opt/openjdk/bin/java"
      if vim.fn.executable(java) == 1 then
        vim.list_extend(opts.cmd, { "--java-executable", java })
      end
    end,
  },

  -- JetBrains-style keys (Cmd combos don't reach nvim through the terminal/tmux,
  -- so F-keys and Alt are used; Alt needs "Option as Meta" in the terminal).
  {
    "LazyVim/LazyVim",
    keys = {
      { "<S-F6>", vim.lsp.buf.rename, desc = "Rename (GoLand Shift+F6)" },
      { "<M-CR>", vim.lsp.buf.code_action, mode = { "n", "v" }, desc = "Code Action (GoLand Alt+Enter)" },
      {
        "<F2>",
        function() vim.diagnostic.jump({ count = 1, float = true }) end,
        desc = "Next problem (GoLand F2)",
      },
      {
        "<S-F2>",
        function() vim.diagnostic.jump({ count = -1, float = true }) end,
        desc = "Prev problem (GoLand Shift+F2)",
      },
      { "<M-1>", "<cmd>Neotree toggle<cr>", desc = "Project tree (GoLand Cmd+1)" },
      { "<M-7>", "<cmd>Outline<cr>", desc = "Structure (GoLand Cmd+7)" },
    },
  },
}
