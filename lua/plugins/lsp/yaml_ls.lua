local lspconfig = require("lspconfig")
lspconfig.yamlls.setup{
  settings = {
    yaml = {
      kubernetesCRDStore = {
        enable = true,
        url = "https://crd-schemas.kedge-crd-schemas.stable.c1.k8s.heb.com",
      },
      schemas = {
        kubernetes = { "platform-api/**/*.yaml", "k387899/*.yaml" },
      },
    },
  },
}
