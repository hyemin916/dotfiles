-- Smooth scroll animation made <C-d>/<C-u> lag and drop key presses
-- (measured in a large Java file), so turn it off.
return {
  "folke/snacks.nvim",
  opts = {
    scroll = { enabled = false },
  },
}
