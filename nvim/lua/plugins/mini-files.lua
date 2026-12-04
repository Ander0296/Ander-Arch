-- mini.files con los atajos del libro (Listado 14, cap. 5.4), ajustado el 2026-12-03:
--   <leader>e  = directorio del archivo actual
--   <leader>E  = cwd
--   <leader>fm = raíz (root) del proyecto (pisa el <leader>fm del extra)
--   <leader>fM = cwd (lo trae el extra, no se toca: keys se FUSIONA con el del extra)
-- Diferencia con el libro: si mini.files ya está abierto, el mismo atajo lo cierra (toggle).
-- Snacks Explorer y sus <leader>e/E se apagan en disabled.lua, no acá.
-- Además: lo borrado va a una papelera propia de mini.files (ver permanent_delete abajo).

local function toggle(dir)
  return function()
    local MiniFiles = require("mini.files")
    if not MiniFiles.close() then
      MiniFiles.open(dir(), true)
    end
  end
end

return {
  "nvim-mini/mini.files",
  -- Cargar al arrancar (no esperar a un atajo): si no, al hacer :e . todavía no
  -- está cargado y abre netrw. Lo pide la ayuda de mini.files para
  -- use_as_default_explorer.
  lazy = false,
  opts = {
    options = {
      -- Al borrar (dd + = + y), mover a ~/.local/share/nvim/mini.files/trash/
      -- en vez de eliminar para siempre. Ojo: de dos archivos borrados con el
      -- mismo nombre guarda solo el último, y la carpeta no se vacía sola.
      permanent_delete = false,
      -- Abrir carpetas (:e . o nvim .) con mini.files en vez de netrw.
      -- LazyVim lo trae en false porque usa el explorer de Snacks, que acá
      -- está apagado en disabled.lua.
      use_as_default_explorer = true,
    },
  },
  keys = {
    {
      "<leader>e",
      toggle(function()
        return vim.api.nvim_buf_get_name(0)
      end),
      desc = "mini.files (directory of current file)",
    },
    {
      "<leader>E",
      toggle(function()
        return vim.uv.cwd()
      end),
      desc = "mini.files (cwd)",
    },
    {
      "<leader>fm",
      toggle(function()
        return LazyVim.root()
      end),
      desc = "mini.files (root)",
    },
  },
}
