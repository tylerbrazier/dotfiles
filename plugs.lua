-- :help vim.pack
-- These are cloned into ~/.local/share/nvim/site/pack/core/opt
-- To work on these, manually clone into ~/.config/nvim/pack/whatever/start
-- and nvim should load them first as long as 'packpath' has
-- ~/.config/nvim before ~/.local/share/nvim/site (:set packpath?)
vim.pack.add({
	"https://github.com/tylerbrazier/vim-forgit",
	"https://github.com/tylerbrazier/vim-marcos",
	-- "https://github.com/tylerbrazier/vim-rwx", TODO add maps to dir.lua
	"https://github.com/tylerbrazier/vim-y",
	"https://github.com/tylerbrazier/vim-renegade",
	"https://github.com/tylerbrazier/vim-flintstone",
	"https://github.com/tylerbrazier/vim-compilers",
	"https://github.com/tylerbrazier/vim-mdown",
	"https://github.com/tylerbrazier/vim-gc",
	"https://github.com/tylerbrazier/nvim-gh",
	"https://github.com/tylerbrazier/nvim-gx",
	"https://github.com/tylerbrazier/nvim-clmt",
	"https://github.com/tylerbrazier/nvim-rewind",
	"https://github.com/neovim/nvim-lspconfig", -- :help lspconfig
	"https://github.com/lewis6991/gitsigns.nvim",
	"https://github.com/tpope/vim-surround",
	"https://github.com/tpope/vim-repeat",
})

vim.lsp.enable({
	-- :help lspconfig-all
	"tsc", -- npm i (-g/-D) typescript
	"biome", -- npm i (-g/-D) @biomejs/biome
	"stylua", -- npm i -g @johnnymorganz/stylua-bin (or pacman/brew)
	"lua_ls", -- pacman/brew
})

-- :help lsp-quickstart
-- :help lspconfig-all
vim.lsp.config("lua_ls", {
	root_markers = { ".git" },
	settings = {
		Lua = {
			runtime = { version = "LuaJIT" },
			workspace = {
				checkThirdParty = false,
				library = { vim.env.VIMRUNTIME },
			},
		},
	},
})

vim.cmd("colorscheme flagstone")

vim.keymap.set("n", "g<Up>", ":lua vim.pack.update()<CR>")

-- mappings similar to other lsp actions (:help lsp-defaults)
vim.keymap.set("n", "grf", ":lua vim.lsp.buf.format()<CR>")
vim.keymap.set("n", "grh", ":checkhealth vim.lsp<CR>")
vim.keymap.set("n", "grc", function()
	print("Attached LSP clients: " .. table.concat(
		vim.tbl_map(function(c)
			return c.name
		end, vim.lsp.get_clients({ bufnr = 0 })),
		", "
	))
end)

vim.keymap.set("n", "gsp", ":Gitsigns preview_hunk<CR>")
vim.keymap.set("n", "gss", ":Gitsigns stage_hunk<CR>")
vim.keymap.set("n", "gsr", ":Gitsigns reset_hunk<CR>")
vim.keymap.set("n", "]g", ":Gitsigns nav_hunk next<CR>")
vim.keymap.set("n", "[g", ":Gitsigns nav_hunk prev<CR>")
