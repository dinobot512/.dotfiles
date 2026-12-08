-- lua/keybinds.lua
-- df nvim configs
-- Keybinds
vim.g.mapleader = ' '               -- leader key

-- Window Navigation
vim.keymap.set('n', '<M-h>', '<C-w>h',          { desc = 'Move to left window' })
vim.keymap.set('n', '<M-j>', '<C-w>j',          { desc = 'Move to window below' })
vim.keymap.set('n', '<M-k>', '<C-w>k',          { desc = 'Move to window above' })
vim.keymap.set('n', '<M-l>', '<C-w>l',          { desc = 'Move to right window' })
vim.keymap.set('n', '<M-s>', '<C-w>s',          { desc = 'Split window horizontally' })
vim.keymap.set('n', '<M-v>', '<C-w>v',          { desc = 'Split window vertically' })
vim.keymap.set('n', '<M-T>', '<C-w>T',          { desc = 'Move the current split window into its own tab' })
--vim.keymap.set('n', '<tab>', 'gt',              { desc = 'Move to next tab' })
--vim.keymap.set('n', '<S-tab>', 'gT',            { desc = 'Move to previous tab' })
vim.keymap.set('n', '<M-q>', '<C-w>q',          { desc = 'Quit window' })
vim.keymap.set('n', '<M-w>', '<cmd>write<cr>',  { desc = 'Write buffer' })
vim.keymap.set('n', '<M-x>', '<cmd>x<cr>',      { desc = 'Write buffer and quit window' })
vim.keymap.set("n", "H", "^",                   { desc = 'Move to beginning of line' })
vim.keymap.set("n", "L", "$",                   { desc = 'Move to end of line' })
vim.keymap.set({"n", "v"}, "K", "<C-u>" ,       { desc = 'Move half page up' })
vim.keymap.set({"n", "v"}, "J", "<C-d>" ,       { desc = 'Move half page down' })

-- Buffers
vim.keymap.set('n', '<Leader>bn', '<cmd>bn<cr>', { desc = 'Go to next buffer'})
vim.keymap.set('n', '<Leader>bp', '<cmd>bp<cr>', { desc = 'Go to previous buffer'})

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
vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- Markdown
vim.keymap.set('n', '<Leader>spell', '<cmd>set spell!<cr>', { desc = 'Toggle spellcheck'})

vim.keymap.set('n', '<Leader>e', vim.diagnostic.open_float) -- open inline error
