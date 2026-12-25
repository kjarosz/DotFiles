-- tree-sitter CLI >= 0.25 rejects the --no-bindings flag nvim-treesitter (master) passes to
-- `tree-sitter generate`. Set the args before setup(): sync_install builds parsers inside setup().
if vim.fn.executable("tree-sitter") == 1 then
  local ts_install = require('nvim-treesitter.install')
  ts_install.ts_generate_args = { 'generate', '--abi', tostring(vim.treesitter.language_version) }
end

require'nvim-treesitter.configs'.setup {
  -- A list of parser names, or "all" (the five listed parsers should always be installed)
  ensure_installed = { "c", "cpp", "lua", "javascript", "java", "kotlin", "go", "vim", "vimdoc", "query", "rust", "latex" },

  -- Install parsers synchronously (only applied to `ensure_installed`)
  sync_install = true,

  -- Automatically install missing parsers when entering buffer
  -- Recommendation: set to false if you don't have `tree-sitter` CLI installed locally
  auto_install = true,

  ---- If you need to change the installation directory of the parsers (see -> Advanced Setup)
  -- parser_install_dir = "/some/path/to/store/parsers", -- Remember to run vim.opt.runtimepath:append("/some/path/to/store/parsers")!

  highlight = {
    enable = true,
  },
}
