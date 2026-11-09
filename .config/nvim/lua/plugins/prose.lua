return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        harper_ls = {
          filetypes = { "markdown", "typst", "tex" },
          settings = {
            ["harper-ls"] = {
              linters = { SpellCheck = true },
            },
          },
        },
      },
    },
  },
}
