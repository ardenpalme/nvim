vim.keymap.set("n", "<leader>pv", function() vim.cmd("Ex") end)
vim.api.nvim_set_keymap('i', '<RightMouse>', '<Esc>"+pa', { noremap = true })  -- Paste in insert mode

local harpoon = require("harpoon")
harpoon:setup() -- REQUIRED
vim.keymap.set("n", "<leader>a", function() harpoon:list():add() end)
vim.keymap.set("n", "<C-e>", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end)
vim.keymap.set("n", "<C-h>", function() harpoon:list():select(1) end)
vim.keymap.set("n", "<C-t>", function() harpoon:list():select(2) end)
vim.keymap.set("n", "<C-n>", function() harpoon:list():select(3) end)
vim.keymap.set("n", "<C-s>", function() harpoon:list():select(4) end)
vim.keymap.set("n", "<C-S-P>", function() harpoon:list():prev() end) -- Toggle prev & next buffers 
vim.keymap.set("n", "<C-S-N>", function() harpoon:list():next() end)

local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>pf', builtin.find_files, {})
vim.keymap.set('n', '<C-p>', builtin.git_files, {})
vim.keymap.set('n', '<leader>ps', function()
	builtin.grep_string({search = vim.fn.input("Grep > ")})
end)

-- BEGIN Claude Sonnet 5.5. -- 
vim.keymap.set("n", "<leader>xx", function()
  vim.diagnostic.setqflist({ open = true })
end, { desc = "Diagnostics -> quickfix" })
vim.keymap.set("n", "<leader>xe", function()
  vim.diagnostic.setqflist({ open = true, severity = vim.diagnostic.severity.ERROR })
end, { desc = "Errors -> quickfix" })
-- END Claude Sonnet 5.5. -- 

