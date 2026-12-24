describe('Langmapper: remap all ctrls', function()
  require('langmapper').setup()
  it('Processes a translated Ctrl-W before a queued direction', function()
    local left = vim.api.nvim_get_current_win()
    vim.cmd('rightbelow vsplit')
    local right = vim.api.nvim_get_current_win()
    local keys = vim.api.nvim_replace_termcodes('<C-ц>р', true, true, true)
    vim.api.nvim_feedkeys(keys, 'mxt', false)
    local selected = vim.api.nvim_get_current_win()
    vim.api.nvim_win_close(right, false)
    assert.are.equal(left, selected)
  end)

  local c = require('langmapper.config').config
  local en = c.default_layout
  local en_list = vim.split(en:gsub('%u', ''), '', { plain = true })
  local ru = c.layouts.ru.layout
  for _, char in ipairs(en_list) do
    local tr_char = vim.fn.tr(char, en, ru)
    local key = '<C-' .. tr_char .. '>'
    if not en:find(tr_char, 1, true) then
      it(('Has mappings for %s'):format(key), function()
        assert.are_not.equal('', vim.fn.maparg(key, 'n'))
      end)
    end
  end
end)
