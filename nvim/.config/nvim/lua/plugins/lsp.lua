return {
  {
    'williamboman/mason.nvim',
    config = function()
      require('mason').setup()
    end
  },
  {
    'williamboman/mason-lspconfig.nvim',
    config = function()
      require('mason-lspconfig').setup({
        ensure_installed = {
          "lua_ls",
          "bashls",
          "jsonls",
          "yamlls",
          "marksman",
          "jdtls",
          "sqlls",
          "lemminx",
          "kotlin_language_server"
        },
        opts = {
          auto_install = true,
        }
      })
    end
  },
  {
    'neovim/nvim-lspconfig',
    config = function()
      local capabilities = require('cmp_nvim_lsp').default_capabilities()

      local servers = {
        { name = 'lua_ls', filetypes = { 'lua' } },
        { name = 'bashls', filetypes = { 'sh', 'bash' } },
        { name = 'jsonls', filetypes = { 'json', 'jsonc' } },
        { name = 'yamlls', filetypes = { 'yaml', 'yaml.docker-compose', 'yaml.gitlab' } },
        { name = 'marksman', filetypes = { 'md' } },
        { name = 'sqlls', filetypes = { 'sql' } },
        { name = 'lemminx', filetypes = { 'xml', 'xsd', 'xsl', 'xslt', 'ini', 'txt' } },
        { name = 'kotlin_language_server', filetypes = { 'kotlin', 'kt' } },
      }

      for _, server in ipairs(servers) do
        vim.lsp.config(server.name, {
          capabilities = capabilities,
          filetypes = server.filetypes,
        })
        vim.lsp.enable(server.name)
      end
    end
  }
}
