-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Borra el autocmd de LazyVim que, en archivos de texto (text, markdown,
-- gitcommit...), partía las líneas largas (wrap) y prendía la ortografía en
-- inglés (spell), que subraya todo lo escrito en español.
-- Para un buffer puntual se vuelven a prender con <leader>uw (wrap) y <leader>us (spell).
vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Registro de teclas para los ejercicios del proyecto Vim: guarda cada tecla
-- que se escribe en ~/.local/state/nvim/teclas.log. El archivo se vacía cada
-- vez que se abre nvim, así que siempre tiene solo la última sesión.
-- Los clics quedan como <LeftMouse>; la rueda y el arrastre del mouse se ignoran.
-- Para desactivarlo, borrar este bloque.
local keylog = io.open(vim.fn.stdpath("state") .. "/teclas.log", "w")
if keylog then
  local ignored = { "ScrollWheel", "Drag", "Release", "MouseMove" }
  vim.on_key(function(_, typed)
    if not typed or typed == "" then
      return
    end
    local key = vim.fn.keytrans(typed)
    for _, pattern in ipairs(ignored) do
      if key:find(pattern) then
        return
      end
    end
    keylog:write(key)
    keylog:flush()
  end, vim.api.nvim_create_namespace("keylog"))
end
