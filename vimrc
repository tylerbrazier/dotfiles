set notimeout
set nomore
set wildmode=full:lastused
set cdpath=,$HOME/src

" :help package-nohlsearch
packadd nohlsearch

nnoremap j gj
nnoremap k gk
cnoremap <C-P> <Up>
cnoremap <C-N> <Down>

nnoremap <Space>w :w<CR>
nnoremap <Space>q :q<CR>
nnoremap <Space>e :e <C-D>
nnoremap <Space>r :e %:h/<C-D>
nnoremap <Space>a :e #<CR>
nnoremap <Space>b :b <C-D>
nnoremap <Space>d :ls<CR>:bd<Space>
nnoremap <Space>f :find<Space>
nnoremap <Space>g :grep<Space>
vnoremap <Space>g "gy:grep <C-R>=shellescape(@g)<CR>
nnoremap <Space>m :make <Up>
nnoremap <Space>cm :compiler!<Space>
nnoremap <Space>co :below copen<Bar>setl nowrap cursorline<CR>
nnoremap <Space>cc :cclose<CR>
nnoremap <Space>cd :lcd<Space>
nnoremap <Space>S :mksession! <C-R>=v:this_session<CR>
nnoremap <Space>x :new $HOME/.scratch.txt<CR>
nnoremap <Space>z :set foldcolumn=auto<CR>zfi{

nnoremap <Space><CR> :below term<CR>
nnoremap <Space><BS> :below term <Up>
tnoremap <C-X> <C-\><C-N>

nnoremap <Space>iw :setl invwrap wrap?<CR>
nnoremap <Space>im :setl invmore more?<CR>
nnoremap <Space>is :setl invspell spell?<CR>
nnoremap <Space>in :setl invnumber number?<CR>
nnoremap <Space>il :setl invlinebreak linebreak?<CR>
nnoremap <Space>ii :setl invignorecase ignorecase?<CR>
nnoremap <Space>ic :let &l:cc = (&cc > 0) ? 0 : <Up>

nnoremap <Space>s <C-W>s
nnoremap <Space>v <C-W>v
nnoremap <Space>h <C-W>h
nnoremap <Space>j <C-W>j
nnoremap <Space>k <C-W>k
nnoremap <Space>l <C-W>l
nnoremap <Space>H <C-W>H
nnoremap <Space>J <C-W>J
nnoremap <Space>K <C-W>K
nnoremap <Space>L <C-W>L

nnoremap <Space>t :tab split<CR>
nnoremap <Space>1 1gt
nnoremap <Space>2 2gt
nnoremap <Space>3 3gt
nnoremap <Space>4 4gt
nnoremap <Space>5 5gt
nnoremap <Space>6 6gt
nnoremap <Space>7 7gt
nnoremap <Space>8 8gt
nnoremap <Space>9 9gt
nnoremap <Space>0 :tablast<CR>
nnoremap <Space>- :tabmove -<CR>
nnoremap <Space>+ :tabmove +<CR>
