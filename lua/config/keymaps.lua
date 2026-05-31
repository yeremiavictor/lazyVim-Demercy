-- Mempersingkat fungsi map bawaan Neovim
local map = vim.keymap.set
local opts = { silent = true }

-- Helper untuk menggabungkan opsi default dengan deskripsi kustom
local function with_desc(desc_str, extra_opts)
  local merged = vim.tbl_deep_extend("force", opts, { desc = desc_str })
  if extra_opts then
    merged = vim.tbl_deep_extend("force", merged, extra_opts)
  end
  return merged
end

-- =========================================================================
-- 1. NAVIGASI TABS & SIDEBAR (Gaya VS Code)
-- =========================================================================
map("n", "<C-b>", ":Neotree toggle<CR>", with_desc("Toggle Sidebar"))
map("n", "<C-p>", ":Telescope find_files<CR>", with_desc("Telescope Find Files"))
map("n", "<Tab>", ":bnext<CR>", with_desc("Next Tab Buffer"))
map("n", "<S-Tab>", ":bprevious<CR>", with_desc("Previous Tab Buffer"))
map("n", "<C-w>", ":bdelete<CR>", with_desc("Close Active Tab Buffer"))

-- =========================================================================
-- 2. PENCARIAN TEKS / SEARCH (Gaya VS Code)
-- =========================================================================
map({ "n", "v" }, "<D-f>", function()
  if pcall(require, "snacks") then Snacks.picker.lines() else vim.cmd("Telescope current_buffer_fuzzy_find") end
end, with_desc("Find Text in Current File"))

map({ "n", "v" }, "<D-S-f>", function()
  if pcall(require, "snacks") then Snacks.picker.grep() else vim.cmd("Telescope live_grep") end
end, with_desc("Find Text Globally in Project"))

-- =========================================================================
-- 3. COPY, PASTE, CUT STANDAR macOS (Cmd+C, Cmd+V, Cmd+X)
-- =========================================================================
map("v", "<D-c>", '"+y', with_desc("Copy (macOS)"))
map("v", "<D-x>", '"+d', with_desc("Cut (macOS)"))
map("n", "<D-v>", '"+p', with_desc("Paste (macOS)"))
map("i", "<D-v>", "<C-r>+", with_desc("Paste di Insert Mode"))

-- =========================================================================
-- 4. DUPLIKASI BARIS (Option + Shift + Panah Atas/Bawah)
-- =========================================================================
map("n", "<A-S-Down>", ":copy .<CR>", with_desc("Duplicate Line Down"))
map("n", "<A-S-Up>", ":copy .-1<CR>", with_desc("Duplicate Line Up"))
map("v", "<A-S-Down>", ":'<,'>copy '><CR>", with_desc("Duplicate Selection Down"))

-- =========================================================================
-- 5. PINDAHKAN BARIS (Option + Panah Atas/Bawah)
-- =========================================================================
map("n", "<A-Down>", ":m .+1<CR>==", with_desc("Move Line Down"))
map("n", "<A-Up>", ":m .-2<CR>==", with_desc("Move Line Up"))
map("v", "<A-Down>", ":m '>+1<CR>gv=gv", with_desc("Move Selection Down"))
map("v", "<A-Up>", ":m '<-2<CR>gv=gv", with_desc("Move Selection Up"))

-- =========================================================================
-- 6. KONTROL UTAMA: SAVE, COMMENT, SELECT ALL (Cmd + S / A / /)
-- =========================================================================
map({ "n", "i", "v" }, "<D-s>", "<cmd>w<cr><esc>", with_desc("Save File"))
map({ "n", "v" }, "<D-/>", "gc", with_desc("Toggle Comment", { remap = true }))
map({ "n", "v" }, "<D-a>", "ggVG", with_desc("Select All (macOS)"))
map("i", "<D-a>", "<Esc>ggVG", with_desc("Select All dari Insert Mode"))

-- =========================================================================
-- 7. UNDO & REDO (Cmd+Z & Cmd+Shift+Z)
-- =========================================================================
map("n", "<D-z>", "u", with_desc("Undo"))
map("i", "<D-z>", "<Cmd>undo<CR>", with_desc("Undo"))
map("n", "<D-S-z>", "<C-r>", with_desc("Redo"))

-- =========================================================================
-- 8. KONTROL TERMINAL TERINTEGRASI (Perbaikan Total Menggunakan Ctrl + T)
-- =========================================================================

-- Buka/Tutup Terminal Aktif Terakhir (Ctrl + `)
map("n", "<C-`>", function()
  Snacks.terminal.toggle(nil, { cwd = LazyVim.root(), win = { position = "bottom", height = 10 } })
end, with_desc("Toggle Terminal (Normal)"))

map("t", "<C-`>", function()
  vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<C-\\><C-n>", true, true, true), "n", false)
  Snacks.terminal.toggle(nil, { cwd = LazyVim.root(), win = { position = "bottom", height = 10 } })
end, with_desc("Toggle Terminal (Terminal Mode)"))


-- TAMBAH TAB BARU DI TERMINAL BOTTOM (Dialihkan ke Ctrl + T agar lolos dari intersepsi Kitty)
map("n", "<C-t>", function()
  Snacks.terminal.open(nil, { 
    cwd = LazyVim.root(),
    win = { position = "bottom", height = 10 },
    count = math.random(10, 99) 
  })
end, with_desc("Tambah Tab Sesi Terminal Baru (Normal)"))

map("t", "<C-t>", function()
  vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<C-\\><C-n>", true, true, true), "n", false)
  Snacks.terminal.open(nil, { 
    cwd = LazyVim.root(),
    win = { position = "bottom", height = 10 },
    count = math.random(10, 99) 
  })
end, with_desc("Tambah Tab Sesi Terminal Baru (Terminal Mode)"))


-- PILIH TAB VIA MENU VISUAL (Cmd + Shift + T)
map("n", "<D-S-t>", function()
  Snacks.picker.buffers({ filter = { filetype = "terminal" } })
end, with_desc("List Semua Sesi Terminal Aktif (Normal)"))

map("t", "<D-S-t>", function()
  vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<C-\\><C-n>", true, true, true), "n", false)
  Snacks.picker.buffers({ filter = { filetype = "terminal" } })
end, with_desc("List Semua Sesi Terminal Aktif (Terminal Mode)"))


-- NAVIGASI ANTAR TAB TERMINAL (Saat kursor berada di dalam terminal)
map("t", "<C-Right>", [[<C-\><C-n>:bnext<CR>i]], with_desc("Pindah Ke Tab Terminal Kanan"))
map("t", "<C-Left>", [[<C-\><C-n>:bprevious<CR>i]], with_desc("Pindah Ke Tab Terminal Kiri"))

-- =========================================================================
-- 9. FITUR LINE BREAK (Cmd + Enter ala VS Code)
-- =========================================================================
map("n", "<D-CR>", "o", with_desc("Insert Line Below (VS Code)"))
map("i", "<D-CR>", "<Esc>o", with_desc("Insert Line Below from Insert Mode (VS Code)"))

