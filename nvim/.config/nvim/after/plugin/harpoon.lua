local harpoon = require("harpoon")
harpoon:setup()

vim.keymap.set("n", "<leader>hm", function() harpoon:list():add() end)
vim.keymap.set("n", "<leader>hh", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end)

for i = 1, 9 do
    vim.keymap.set("n", "<A-" .. i .. ">", function() harpoon:list():select(i) end)
end
