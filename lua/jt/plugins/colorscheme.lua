return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    config = function()
      require("catppuccin").setup({
        flavour = "macchiato", -- specifically sets the macchiato variant
        transparent_background = true, -- or true if you prefer transparent terminals
      })

      vim.cmd.colorscheme("catppuccin")
    end,
  },
}
