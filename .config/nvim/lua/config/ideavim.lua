-- Keymaps ported from ~/.ideavimrc (IntelliJ actions -> nvim equivalents)
-- Loaded at the end of lua/config/keymaps.lua
--
-- Only keys that do not clash with built-in vim keys or existing keymaps.
-- Already the same in nvim (LazyVim defaults or keymaps.lua), so not repeated here:
--   options: clipboard, incsearch, smartcase, number, relativenumber, cursorline
--   leader=Space, jk -> Esc, visual < >, <C-h/j/k/l>, <Tab>/<S-Tab>, <leader>a,
--   K (hover), <leader>| / <leader>- (split), <leader>bd, <leader>, , <leader>sg,
--   <leader>gg, <leader>cs
--   surround -> mini.surround (gs...), commentary -> gc, easymotion -> leap, NERDTree -> neo-tree

local map = vim.keymap.set

-- \e : edit this file (ideavimrc: edit ~/.ideavimrc)
map("n", "\\e", function()
  vim.cmd.edit(vim.fn.stdpath("config") .. "/lua/config/ideavim.lua")
end, { desc = "[I]Edit ideavim keymaps" })

-- gl : GotoFile
map("n", "gl", "<cmd>Telescope frecency workspace=CWD theme=ivy<cr>", { desc = "[I]Go to file" })

-- gb : Back
map("n", "gb", "<C-o>", { desc = "[I]Back" })

-- <leader>th : TypeHierarchy
map("n", "<leader>th", function()
  vim.lsp.buf.typehierarchy("subtypes")
end, { desc = "[I]Type hierarchy (subtypes)" })

-- <leader>zz : CloseAllEditors
map("n", "<leader>zz", function()
  Snacks.bufdelete.all()
end, { desc = "[I]Close all buffers" })

-- <leader>zu / <leader>zk : ExpandAllRegions / CollapseAllRegions
map("n", "<leader>zu", "zR", { desc = "[I]Expand all folds" })
map("n", "<leader>zk", "zM", { desc = "[I]Collapse all folds" })

-- <C-=> : Unsplit
map("n", "<C-=>", "<cmd>only<cr>", { desc = "[I]Close other windows" })
