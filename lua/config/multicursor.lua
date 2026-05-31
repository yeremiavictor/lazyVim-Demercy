return {
  {
    "mg979/vim-visual-multi",
    event = { "BufReadPost", "BufNewFile" },
    init = function()
      -- Menyamakan shortcut utama dengan VS Code macOS (Cmd + D)
      vim.g.VM_maps = {
        ["Find Under"] = "<D-d>",
        ["Find Subword Under"] = "<D-d>",
      }
    end,
  },
}

