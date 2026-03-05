-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")
-- override the low contrast setting in gruvbox. I needed something higher contrast
vim.api.nvim_set_hl(0, "LineNrAbove", { fg = "#3480EB" })
vim.api.nvim_set_hl(0, "LineNrBelow", { fg = "#3480EB" })

function _G.RunPythonInSplit()
  vim.cmd("vs | terminal python3 %")
end

vim.keymap.set("n", "<C-S-R>", ":lua _G.RunPythonInSplit()<CR>", { noremap = true })
vim.keymap.set("t", "<Esc>", [[<C-\><C-n>:q!<CR>]], { noremap = true })
vim.api.nvim_set_keymap("n", "<leader>q", ":q!<CR>", { noremap = true, silent = true })
vim.opt.wrap = true
