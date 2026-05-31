return {
  -- 1. Pasang friendly-snippets secara mandiri tanpa memicu fungsi internal terlalu cepat
  {
    "rafamadriz/friendly-snippets",
  },

  -- 2. Konfigurasi LuaSnip untuk memuat cuplikan kode dari friendly-snippets dengan aman
  {
    "L3MON4D3/LuaSnip",
    dependencies = { "rafamadriz/friendly-snippets" },
    config = function(_, opts)
      -- Jalankan inisialisasi bawaan LuaSnip terlebih dahulu
      require("luasnip").setup(opts)
      
      -- Muat snippet bergaya VS Code setelah LuaSnip dipastikan aktif
      require("luasnip.loaders.from_vscode").lazy_load()
    end,
  },
}

