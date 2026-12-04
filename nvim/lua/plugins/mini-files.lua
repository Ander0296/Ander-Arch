-- mini.files en lugar del explorador de Snacks (decisión del 2026-12-03).
-- <leader>e y <leader>E pasan de Snacks Explorer a mini.files, con el mismo par
-- de siempre: minúscula = raíz (root) del proyecto, mayúscula = cwd.
-- Si mini.files ya está abierto, el mismo atajo lo cierra (como hacía el explorador).
-- <leader>fm / <leader>fM (directorio del archivo actual / cwd) siguen como los trae el extra.
-- Además: lo borrado va a una papelera propia de mini.files (ver permanent_delete abajo).
-- Para volver al explorador de Snacks, borrar este archivo.

local function toggle(dir)
  return function()
    local MiniFiles = require("mini.files")
    if not MiniFiles.close() then
      MiniFiles.open(dir(), true)
    end
  end
end

return {
  {
    "folke/snacks.nvim",
    keys = {
      { "<leader>e", false },
      { "<leader>E", false },
    },
  },
  {
    "nvim-mini/mini.files",
    opts = {
      options = {
        -- Al borrar (dd + = + y), mover a ~/.local/share/nvim/mini.files/trash/
        -- en vez de eliminar para siempre. Ojo: de dos archivos borrados con el
        -- mismo nombre guarda solo el último, y la carpeta no se vacía sola.
        permanent_delete = false,
      },
    },
    keys = {
      {
        "<leader>e",
        toggle(function()
          return LazyVim.root()
        end),
        desc = "mini.files (root dir)",
      },
      {
        "<leader>E",
        toggle(function()
          return vim.uv.cwd()
        end),
        desc = "mini.files (cwd)",
      },
    },
  },
}
