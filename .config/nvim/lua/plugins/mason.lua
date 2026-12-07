local function ensure_installed(pkg_names)
  local registry = require 'mason-registry'
  for _, pkg_name in ipairs(pkg_names) do
    local pkg = registry.get_package(pkg_name)
    if not pkg:is_installed() then
      pkg:install()
    end
  end
end

vim.pack.add {
  'https://github.com/mason-org/mason.nvim',
  'https://github.com/neovim/nvim-lspconfig',
}

require('mason').setup()

ensure_installed { 'tree-sitter-cli' }
