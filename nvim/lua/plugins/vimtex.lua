return {
  'lervag/vimtex',
  lazy = false, -- load immediately (recommended)
  init = function()
    -- These must be set before the plugin loads
    vim.g.vimtex_view_method = 'skim'
    vim.g.vimtex_compiler_method = 'latexmk'
    vim.g.vimtex_quickfix_mode = 1
    vim.g.vimtex_compiler_latexmk = {
      continuous = 0,
      options = {
        -- '-verbose',
        '-file-line-error',
        '-synctex=1',
        '-interaction=nonstopmode',
        '-shell-escape',
        -- NOTE: intentionally no '-pvc'
      },
    }
    -- No conceal:
    vim.g.vimtex_syntax_conceal_disable = 1
  end,
}
