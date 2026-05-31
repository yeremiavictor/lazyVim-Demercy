-- Bootstrap lazy.nvim (Otomatis download manajer plugin jika belum ada)
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com", "--branch=stable", lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- Pengaturan dasar ala VS Code (Line number, Tab space, Mouse support)
vim.opt.number = true          -- Menampilkan nomor baris
vim.opt.relativenumber = false -- Nomor baris statis seperti VS Code
vim.opt.mouse = "a"            -- Klik & scroll pakai mouse/trackpad Mac
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.termguicolors = true   -- Mengaktifkan warna RGB 24-bit

-- Muat plugin dan keymaps
require("lazy").setup("plugins")
require("keymaps")

-- Otomatis buka Sidebar saat nvim dibuka kosong
vim.api.nvim_create_autocmd("VimEnter", {
  callback = function()
    if vim.fn.argc() == 0 and vim.api.nvim_buf_get_name(0) == "" then
      vim.cmd("Neotree show")
    end
  end,
})

