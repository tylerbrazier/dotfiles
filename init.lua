vim.cmd([[
set notimeout
set nomore
set wildmode=full:lastused
set cdpath=,$HOME/src

" :help package-nohlsearch
packadd nohlsearch

nmap j gj
nmap k gk
cmap <C-P> <Up>
cmap <C-N> <Down>

nmap <Space>w :w<CR>
nmap <Space>q :q<CR>
nmap <Space>e :e <C-D>
nmap <Space>r :e %:h/<C-D>
nmap <Space>a :e #<CR>
nmap <Space>b :b <C-D>
nmap <Space>d :bd <C-D>
nmap <Space>f :find<Space>
nmap <Space>g :grep<Space>
vmap <Space>g "gy:grep <C-R>=shellescape(@g)<CR>
nmap <Space>m :make <Up>
nmap <Space>n :cnext<CR>zz
nmap <Space>p :cprevious<CR>zz
nmap <Space>cm :compiler!<Space>
nmap <Space>co :below copen<Bar>setl nowrap cursorline<CR>
nmap <Space>cc :cclose<CR>
nmap <Space>cd :lcd<Space>
nmap <Space>S :mksession! <C-R>=v:this_session<CR>
nmap <Space>x :e $HOME/.scratch.txt<CR>
nmap <Space>z :set foldcolumn=auto<CR>zfi{

nmap <Space><CR> :term <Up>
tmap <C-X> <C-\><C-N>

nmap <Space>iw :setl invwrap wrap?<CR>
nmap <Space>im :setl invmore more?<CR>
nmap <Space>is :setl invspell spell?<CR>
nmap <Space>in :setl invnumber number?<CR>
nmap <Space>il :setl invlinebreak linebreak?<CR>
nmap <Space>ii :setl invignorecase ignorecase?<CR>
nmap <Space>ic :let &l:cc = (&cc > 0) ? 0 : <Up>

nmap <Space>s <C-W>s
nmap <Space>v <C-W>v
nmap <Space>h <C-W>h
nmap <Space>j <C-W>j
nmap <Space>k <C-W>k
nmap <Space>l <C-W>l
nmap <Space>H <C-W>H
nmap <Space>J <C-W>J
nmap <Space>K <C-W>K
nmap <Space>L <C-W>L

nmap <Space>t :tab split<CR>
nmap <Space>1 1gt
nmap <Space>2 2gt
nmap <Space>3 3gt
nmap <Space>4 4gt
nmap <Space>5 5gt
nmap <Space>6 6gt
nmap <Space>7 7gt
nmap <Space>8 8gt
nmap <Space>9 9gt
nmap <Space>0 :tablast<CR>
nmap <Space>- :tabmove -<CR>
nmap <Space>+ :tabmove +<CR>
]])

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
