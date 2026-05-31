return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      -- Pastikan tabel ensure_installed tersedia
      if type(opts.ensure_installed) == "table" then
        -- Tambahkan norg ke daftar instalasi permanen LazyVim
        table.insert(opts.ensure_installed, "norg")
      end
    end,
  },
}
