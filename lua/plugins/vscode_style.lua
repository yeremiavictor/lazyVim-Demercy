return {
  -- 1. Tema Warna VS Code asli dengan Transparansi Total (Termasuk Terminal Bottom)
  {
    "Mofiqul/vscode.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      -- Mengaktifkan modul transparan bawaan tema VS Code
      require("vscode").setup({
        style = "dark",
        transparent = true,
      })
      vim.cmd.colorscheme("tokyonight-storm")

      -- =========================================================================
      -- KUNCI UTAMA: Memaksa Jendela Terminal Snacks & Sidebar agar Transparan
      -- =========================================================================
      local transparent_groups = {
        "NormalSB", -- Latar belakang area sidebar alternatif
        "SignColumnSB", -- Kolom simbol di area sidebar
        "NeoTreeNormal", -- File explorer utama (Normal)
        "NeoTreeNormalNC", -- File explorer saat tidak fokus
        "SnacksTerminal", -- Latar belakang inti terminal Snacks bawaan LazyVim
        "SnacksTerminalNC", -- Terminal Snacks saat tidak fokus
        "NormalFloat", -- Jendela pop-up mengambang alternatif
        "FloatBorder", -- Bingkai/garis tepi jendela pop-up
        "Terminal", -- Buffer terminal dasar Neovim
      }

      for _, group in ipairs(transparent_groups) do
        -- Mengatur warna latar belakang (bg) ke "NONE" agar tembus pandang
        vim.api.nvim_set_hl(0, group, { bg = "NONE", ctermbg = "NONE" })
      end
    end,
  },

  -- 2. Sidebar Explorer (Sisi Kiri)
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons",
      "MunifTanjim/nui.nvim",
    },
    opts = {
      window = { width = 30 }, -- Lebar sidebar sama seperti VS Code
    },
  },

  -- 3. Tab File di bagian atas
  {
    "akinsho/bufferline.nvim",
    version = "*",
    dependencies = "nvim-tree/nvim-web-devicons",
    opts = {
      options = {
        diagnostics = "nvim_lsp",
        separator_style = "thin",
      },
    },
  },

  -- 4. Terminal Terintegrasi di bawah
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    opts = {
      size = 15,
      open_mapping = [[<C-\>]], -- Ctrl + \ untuk buka/tutup terminal
      direction = "horizontal",
    },
  },

  -- 5. Pencarian File Cepat (Ctrl + P)
  {
    "nvim-telescope/telescope.nvim",
    tag = "0.1.6",
    dependencies = { "nvim-lua/plenary.nvim" },
  },
}
