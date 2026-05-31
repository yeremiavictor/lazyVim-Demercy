return {
  "wfxr/minimap.vim",
  build = "cargo install --locked code-minimap", -- Mengonstruksi minimap secara otomatis
  init = function()
    vim.g.minimap_width = 10
    vim.g.minimap_auto_start = 1 -- Otomatis muncul saat membuka file
  end,
}
