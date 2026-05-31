return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      -- 1. Daftarkan secara eksplisit ke subsistem Mason LazyVim
      servers = {
        emmet_language_server = {
          -- Mengaktifkan Emmet untuk semua ekstensi web esensial
          filetypes = {
            "html",
            "css",
            "scss",
            "javascript",
            "javascriptreact",
            "typescriptreact",
            "php",
            "blade",
          },
        },
      },
    },
    -- 2. Memaksa runtime Neovim mengaitkan emmet dengan filetype blade secara instan
    init = function()
      vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
        pattern = "*.blade.php",
        callback = function()
          vim.bo.filetype = "blade"
        end,
      })
    end,
  },
}

