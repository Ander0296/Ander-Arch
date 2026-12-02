-- Completion is accepted only with <C-y>; <CR> always inserts a new line.
-- LazyVim's default preset is "enter", which accepts on <CR>.
return {
  "saghen/blink.cmp",
  opts = {
    keymap = {
      preset = "default",
    },
  },
}
