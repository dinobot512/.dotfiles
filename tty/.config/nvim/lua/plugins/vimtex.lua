-- lua/plugins/vimtex.lua
-- LaTeX editing. See :h vimtex
-- Main maps (localleader, default "\"): \ll compile (continuous), \lv view,
-- \lk stop, \lc clean aux files, \le errors, \lt TOC
-- Text objects: ie/ae environment, i$/a$ math, id/ad delimiters
-- dse/cse delete/change surrounding env, tse toggle starred env

vim.g.vimtex_view_method = "zathura" -- forward/inverse search via synctex
vim.g.vimtex_quickfix_open_on_warning = 0 -- only pop quickfix for errors
