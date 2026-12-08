-- lua/terminal.lua
-- df nvim configs
-- Terminal

-- Enter terminal mode automatically when opening/entering a terminal buffer
vim.api.nvim_create_autocmd({ 'TermOpen', 'BufEnter' }, {
  pattern = 'term://*',
  command = 'startinsert',
})

-- Leave a terminal with the same Alt-hjkl window navigation
for _, k in ipairs({ 'h', 'j', 'k', 'l' }) do
  vim.keymap.set('t', '<M-' .. k .. '>', '<C-\\><C-n><C-w>' .. k,
    { desc = 'Move to window ' .. k .. ' from terminal' })
end

-- Double Esc to normal mode inside the terminal (single Esc goes to the program)
vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })
