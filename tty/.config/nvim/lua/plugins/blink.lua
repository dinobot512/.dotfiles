-- lua/plugins/blink.lua
-- Completion. See :h blink-cmp-config
require("blink.cmp").setup({
  -- 'super-tab': Tab accept/snippet-jump, C-space menu/docs, C-n/C-p select, C-e hide, C-k signature
  keymap = {
    preset = "super-tab",
    ["<C-y>"] = { "select_and_accept", "fallback" },
    -- first Esc closes the menu (stays in insert); Esc with no menu leaves insert mode
    ["<Esc>"] = { "hide", "fallback" },
  },
  appearance = { nerd_font_variant = "mono" },
  completion = { documentation = { auto_show = false } },
  sources = { default = { "lsp", "path", "buffer" } },
  fuzzy = { implementation = "prefer_rust_with_warning" },
})
