return {
	-- "folke/tokyonight.nvim",
	-- lazy = false, -- Load immediately on startup
	-- priority = 1000, -- Load before all other start plugins
	-- opts = {
	-- 	style = "moon", -- Options: "storm", "moon", "night", or "day"
	-- },
	-- config = function(_, opts)
	-- 	require("tokyonight").setup(opts)
	-- 	vim.cmd.colorscheme("tokyonight")
	-- end,
	{
		"ellisonleao/gruvbox.nvim",
    lazy = false,
		priority = 1000,
		opts = {},
    config = function(_, opts)
      require("gruvbox").setup(opts)
      vim.cmd.colorscheme("gruvbox")
    end
	},
}
