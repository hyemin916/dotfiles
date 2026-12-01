-- https://github.com/olimorris/onedarkpro.nvim
-- "onelight" matches the Ghostty One Light palette (#fafafa / #383a42)

return {
  "olimorris/onedarkpro.nvim",
  lazy = false,
  priority = 1000,
  opts = {
    colors = {
      onelight = {
        bg = "#fafafa",
        fg = "#383a42",
      },
    },
    highlights = {
      -- Same selection color as Ghostty
      Visual = { bg = "#bfceff" },
    },
  },
}
