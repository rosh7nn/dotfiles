return {
  {
    "catppuccin/nvim",
    lazy = false,
    name = "catppuccin",
    priority = 1000,

    config = function()
      require("catppuccin").setup({
        transparent_background = true,
        float = {
          transparent = true,
        },
        integrations = {
          snacks = { enabled = true },
        },
      })
      vim.cmd.colorscheme "catppuccin-mocha"
    end
  }
}
