-- MCNP helpers for Neovim, using toggleterm's terminal 1 (the one <C-\> opens).
-- Put in ~/.config/nvim/lua/mcnp.lua and add  require("mcnp")  to init.lua.
--   <leader>mr  save + run MCNP on this input (clears old outputs first)
--   <leader>mp  save + geometry plot to <name>_geom.pdf (needs <name>.plot)
--   <leader>mk  show the final keff from <name>.o
--   <leader>mo  open <name>.o in this window (Ctrl-^ to come back)

vim.filetype.add { extension = { i = 'mcnp', input = 'mcnp', mcnp = 'mcnp', inp = 'mcnp' } }

local function send(cmd)
  local term = require('toggleterm.terminal').get_or_create_term(1)
  if term.job_id and #vim.fn.systemlist { 'pgrep', '-P', tostring(vim.fn.jobpid(term.job_id)) } > 0 then
    vim.notify('Something is still running in the terminal', vim.log.levels.WARN)
    return
  end
  if not term:is_open() then
    term:open()
  end
  term:send(cmd, true) -- true = keep the cursor in the input file
end

local function run_mcnp()
  vim.cmd 'write'
  local name = vim.fn.expand '%:t:r'
  send(
    string.format(
      'clear; cd %s && rm -f %s.{o,r,r.h5,s,m} && mcnp6 i=%s n=%s. tasks 30',
      vim.fn.shellescape(vim.fn.expand '%:p:h'),
      name,
      vim.fn.expand '%:t',
      name
    )
  )
end

local function plot_mcnp()
  vim.cmd 'write'
  local name = vim.fn.expand '%:t:r'
  send(
    string.format(
      'clear; cd %s && rm -f plotm.ps %s_plt.{o,c,s,r.h5} && mcnp6 i=%s n=%s_plt. ip notek com=%s.plot && ps2pdf plotm.ps %s_geom.pdf',
      vim.fn.shellescape(vim.fn.expand '%:p:h'),
      name,
      vim.fn.expand '%:t',
      name,
      name,
      name
    )
  )
end

vim.api.nvim_create_autocmd('FileType', {
  pattern = 'mcnp',
  callback = function(ev)
    vim.opt_local.expandtab = true
    vim.opt_local.colorcolumn = '6,81'
    vim.opt_local.commentstring = 'c %s'

    local map = function(lhs, fn, desc)
      vim.keymap.set('n', lhs, fn, { buffer = ev.buf, desc = desc })
    end
    map('<leader>mr', run_mcnp, 'MCNP: run')
    map('<leader>mp', plot_mcnp, 'MCNP: geometry plot to PDF')
    map('<leader>mk', function()
      local out = vim.fn.expand '%:p:r' .. '.o'
      vim.notify(vim.fn.systemlist({ 'grep', '-m1', 'final k', out })[1] or 'no keff in ' .. out)
    end, 'MCNP: final keff')
    map('<leader>mo', function()
      vim.cmd.edit(vim.fn.expand '%:r' .. '.o')
    end, 'MCNP: open output')
  end,
})
