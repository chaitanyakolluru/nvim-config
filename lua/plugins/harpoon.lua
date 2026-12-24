local Plugin = { 'theprimeagen/harpoon' }

Plugin.branch = 'harpoon2'

Plugin.dependencies = { 'nvim-lua/plenary.nvim' }

-- This is a list of filetypes that will be used to determine if the plugin should be loaded.
-- Plugin.ft = { "go", "json", "yaml", "protofuf", "lua", "helm", "markdown", "python", "rust", "text", "docker", "html",
--   "terraform", "typescript" }

function Plugin.config()
  local harpoon = require("harpoon")
  harpoon:setup()

  vim.keymap.set("n", "<leader>a", function() harpoon:list():add() end, { desc = "Harpoon - Add file" })
  vim.keymap.set("n", "<C-e>", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end,
    { desc = "Harpoon - Toggle Menu " })

  vim.keymap.set("n", "<C-h>", function() harpoon:list():select(1) end, { desc = "Harpoon - 1st" })
  vim.keymap.set("n", "<C-b>", function() harpoon:list():select(2) end, { desc = "Harpoon - 2st" })
  vim.keymap.set("n", "<C-n>", function() harpoon:list():select(3) end, { desc = "Harpoon - 3st" })
  vim.keymap.set("n", "<C-s>", function() harpoon:list():select(4) end, { desc = "Harpoon - 4st" })
end

return Plugin
