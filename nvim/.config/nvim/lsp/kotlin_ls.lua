return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      kotlin_language_server = {
        cmd = { "kotlin-lsp" },
        filetypes = { "kotlin", "kt", "kts" },
        root_dir = function(fname)
          return require("lspconfig.util").root_pattern(
            "build.gradle.kts",
            "build.gradle", 
            "settings.gradle.kts",
            "settings.gradle"
          )(fname) or require("lspconfig.util").root_pattern("pom.xml", "kotlin")(fname)
        end,
      },
    },
  },
}

