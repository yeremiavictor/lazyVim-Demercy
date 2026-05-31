-- ~/.config/nvim/lua/plugins/alpha_override.lua
return {
  "goolord/alpha-nvim",
  event = "VimEnter",
  config = function()
    local dashboard = require("alpha.themes.dashboard")

    -- Paksa penimpaan header secara eksplisit
    dashboard.section.header.val = {
      "██████╗ ███████╗███╗   ███╗███████╗██████╗  ██████╗██╗   ██╗",
      "██╔══██╗██╔════╝████╗ ████║██╔════╝██╔══██╗██╔════╝╚██╗ ██╔╝",
      "██║  ██║█████╗  ██╔████╔██║█████╗  ██████╔╝██║      ╚████╔╝ ",
      "██║  ██║██╔══╝  ██║╚██╔╝██║██╔══╝  ██╔══██╗██║       ╚██╔╝  ",
      "██████╔╝███████╗██║ ╚═╝ ██║███████╗██║  ██║╚██████╗   ██║   ",
      "╚═════╝ ╚══════╝╚═╝     ╚═╝╚══════╝╚═╝  ╚═╝ ╚═════╝   ╚═╝   ",
    }

    -- Terapkan konfigurasi yang telah dimodifikasi
    require("alpha").setup(dashboard.opts)

    -- Perbarui footer secara dinamis (opsional)
    vim.api.nvim_create_autocmd("User", {
      pattern = "LazyVimStarted",
      callback = function()
        local stats = require("lazy").stats()
        local ms = (math.floor(stats.startuptime * 100 + 0.5) / 100)
        dashboard.section.footer.val = "⚡ Pemuatan selesai dalam " .. ms .. " ms | DEMERCY"
        pcall(vim.cmd.AlphaRedraw)
      end,
    })
  end,
}
