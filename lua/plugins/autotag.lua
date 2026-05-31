return {
  {
    "windwp/nvim-ts-autotag",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      -- 1. Mengaktifkan fitur utama auto-close dan auto-rename tag
      opts = {
        enable_close = true,           -- Otomatis menutup tag (misal: > jadi </div>)
        enable_rename = true,          -- Mengubah tag pembuka akan ikut mengubah tag penutup
        enable_close_on_slash = false, -- Menonaktifkan penutupan otomatis saat mengetik /
      },
      -- 2. Memaksa plugin menganggap file 'blade' sebagai file 'html' untuk penutupan tag
      aliases = {
        ["blade"] = "html",
      },
    },
  }
}

