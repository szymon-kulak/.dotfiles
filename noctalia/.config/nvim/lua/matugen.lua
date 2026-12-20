 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#e8e3e5',
    base01 = '#ded8db',
    base02 = '#d9d3d5',
    base03 = '#898084',
    base04 = '#555052',
    base05 = '#1a1919',
    base06 = '#1a1919',
    base07 = '#1a1919',
    base08 = '#db7b9f',
    base09 = '#625350',
    base0A = '#725a5d',
    base0B = '#84626e',
    base0C = '#544745',
    base0D = '#584149',
    base0E = '#564446',
    base0F = '#725a5d',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#1a1919',          bg = '#e8e3e5' })
  hi('TelescopeBorder',         { fg = '#898084',             bg = '#e8e3e5' })
  hi('TelescopePromptNormal',   { fg = '#1a1919',          bg = '#e8e3e5' })
  hi('TelescopePromptBorder',   { fg = '#898084',             bg = '#e8e3e5' })
  hi('TelescopePromptPrefix',   { fg = '#84626e',             bg = '#e8e3e5' })
  hi('TelescopePromptCounter',  { fg = '#555052',  bg = '#e8e3e5' })
  hi('TelescopePromptTitle',    { fg = '#e8e3e5',             bg = '#84626e' })
  hi('TelescopePreviewTitle',   { fg = '#e8e3e5',             bg = '#725a5d' })
  hi('TelescopeResultsTitle',   { fg = '#e8e3e5',             bg = '#625350' })
  hi('TelescopeSelection',      { fg = '#1a1919',          bg = '#d9d3d5' })
  hi('TelescopeSelectionCaret', { fg = '#84626e',             bg = '#d9d3d5' })
  hi('TelescopeMatching',       { fg = '#84626e',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#1a1919',          bg = '#e8e3e5' })
  hi('MiniPickBorder',         { fg = '#898084',             bg = '#e8e3e5' })
  hi('MiniPickPrompt',   { fg = '#1a1919',          bg = '#e8e3e5' })
  hi('MiniPickPromptPrefix',   { fg = '#84626e',             bg = '#e8e3e5' })
  hi('MiniPickBorderText',    { fg = '#e8e3e5',             bg = '#84626e' })
  hi('MiniPickMatchCurrent',      { fg = '#1a1919',          bg = '#d9d3d5' })
  hi('MiniPickPromptCaret', { fg = '#84626e',             bg = '#d9d3d5' })
  hi('MiniPickMatchRanges',       { fg = '#84626e',             bold = true })
end

-- Register a signal handler for SIGUSR1 (matugen updates).
-- The handler re-requires this module, which re-runs the code below, so the
-- previous handle is stopped first; otherwise handlers double on every signal.
if _G.__matugen_signal then
  _G.__matugen_signal:stop()
  _G.__matugen_signal:close()
end

local signal = vim.uv.new_signal()
_G.__matugen_signal = signal
signal:start(
  'sigusr1',
  vim.schedule_wrap(function()
    package.loaded['matugen'] = nil
    require('matugen').setup()
  end)
)

return M
