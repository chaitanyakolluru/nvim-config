vim.opt.nu = true
vim.opt.relativenumber = true

vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true

vim.opt.smartindent = true
vim.opt.wrap = false

vim.opt.hlsearch = false
vim.opt.incsearch = true

vim.opt.termguicolors = true

vim.opt.scrolloff = 8
vim.opt.updatetime = 50

-- default settings for colorscheme
-- vim.o.background = "dark"
-- vim.g.gruvbox_material_background = "medium"
-- vim.g.gruvbox_material_better_performance = 1

vim.g.mapleader = " "

-- setting conceallevel for obsidian
vim.opt.conceallevel = 1

--- setting to recognize .gitlab-ci.yml as being managed by gitlab-yaml-ls.
vim.filetype.add({
  pattern = {
    ['%.gitlab%-ci%.ya?ml'] = 'yaml.gitlab',
  },
})

--- setting to recognize helm templates as being managed by helm-ls.
vim.filetype.add({
  pattern = {
    [".*/templates/.*%.yaml"] = "helm",
    [".*/templates/.*%.tpl"] = "helm",
  },
})
