local lspconfig = require("lspconfig")
lspconfig.gopls.setup{
  settings = {
    gopls = {
      analyses = {
        SA1019 = false,  -- disable "deprecated" warnings
        unusedparams = true,
        deprecated = false,
      },
      buildFlags = {"-tags=e2e,integration,perf,perfai"},
      staticcheck = true,
      gofumpt = true,
    },
  },
}
