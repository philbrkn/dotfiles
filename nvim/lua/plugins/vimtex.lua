return {
  'lervag/vimtex',
  lazy = false, -- load immediately (recommended)
  init = function()
    -- These must be set before the plugin loads
    vim.g.vimtex_view_method = 'skim'
    vim.g.vimtex_compiler_method = 'latexmk'
    vim.g.vimtex_quickfix_mode = 1
  end,
}
