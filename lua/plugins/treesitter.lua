local Plugin = { 'nvim-treesitter/nvim-treesitter' }

Plugin.branch = 'main'

-- the main branch does not support lazy-loading
Plugin.lazy = false

Plugin.build = ':TSUpdate'

function Plugin.config()
  -- the tree-sitter CLI is installed by hand in ~/.local/bin, which is not on PATH
  vim.env.PATH = vim.env.PATH .. ':' .. vim.fn.expand('~/.local/bin')

  require('nvim-treesitter').install {
    "asm",
    "bash",
    "c",
    "cpp",
    "csv",
    "diff",
    "dockerfile",
    "earthfile",
    "git_config",
    "gitcommit",
    "gitignore",
    "go",
    "godot_resource",
    "gomod",
    "gosum",
    "gotmpl",
    "groovy",
    "haskell",
    "helm",
    "html",
    "ini",
    "javascript",
    "jsdoc",
    "json",
    "json5",
    "lua",
    "luadoc",
    "luap",
    "make",
    "markdown",
    "markdown_inline",
    "pem",
    "printf",
    "properties",
    "proto",
    "puppet",
    "python",
    "query",
    "regex",
    "requirements",
    "rust",
    "terraform",
    "toml",
    "tsx",
    "typescript",
    "vim",
    "vimdoc",
    "xml",
    "yaml",
  }

  vim.api.nvim_create_autocmd('FileType', {
    callback = function(args)
      -- fails for filetypes without an installed parser
      pcall(vim.treesitter.start, args.buf)
    end,
  })
end

return Plugin
