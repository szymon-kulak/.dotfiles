 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#fbfaef',
    base01 = '#efeee4',
    base02 = '#e9e9de',
    base03 = '#767969',
    base04 = '#45483b',
    base05 = '#1b1c16',
    base06 = '#1b1c16',
    base07 = '#1b1c16',
    base08 = '#ba1a1a',
    base09 = '#0f6942',
    base0A = '#596240',
    base0B = '#4f6317',
    base0C = '#86d7a7',
    base0D = '#b8d078',
    base0E = '#c1cba1',
    base0F = '#dde7bb',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#1b1c16',          bg = '#fbfaef' })
  hi('TelescopeBorder',         { fg = '#767969',             bg = '#fbfaef' })
  hi('TelescopePromptNormal',   { fg = '#1b1c16',          bg = '#fbfaef' })
  hi('TelescopePromptBorder',   { fg = '#767969',             bg = '#fbfaef' })
  hi('TelescopePromptPrefix',   { fg = '#4f6317',             bg = '#fbfaef' })
  hi('TelescopePromptCounter',  { fg = '#45483b',  bg = '#fbfaef' })
  hi('TelescopePromptTitle',    { fg = '#fbfaef',             bg = '#4f6317' })
  hi('TelescopePreviewTitle',   { fg = '#fbfaef',             bg = '#596240' })
  hi('TelescopeResultsTitle',   { fg = '#fbfaef',             bg = '#0f6942' })
  hi('TelescopeSelection',      { fg = '#1b1c16',          bg = '#e9e9de' })
  hi('TelescopeSelectionCaret', { fg = '#4f6317',             bg = '#e9e9de' })
  hi('TelescopeMatching',       { fg = '#4f6317',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#1b1c16',          bg = '#fbfaef' })
  hi('MiniPickBorder',         { fg = '#767969',             bg = '#fbfaef' })
  hi('MiniPickPrompt',   { fg = '#1b1c16',          bg = '#fbfaef' })
  hi('MiniPickPromptPrefix',   { fg = '#4f6317',             bg = '#fbfaef' })
  hi('MiniPickBorderText',    { fg = '#fbfaef',             bg = '#4f6317' })
  hi('MiniPickMatchCurrent',      { fg = '#1b1c16',          bg = '#e9e9de' })
  hi('MiniPickPromptCaret', { fg = '#4f6317',             bg = '#e9e9de' })
  hi('MiniPickMatchRanges',       { fg = '#4f6317',             bold = true })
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
