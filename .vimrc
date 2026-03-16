let mapleader = ' '
let maplocalleader = ' '

call plug#begin('~/.vim/plugged')

Plug 'mbbill/undotree'
Plug 'tpope/vim-surround'

call plug#end()

set path+=**
set wildmode=longest:full,full
set wildoptions=pum
set wildignore=*.exe,*.dll,*.pdb

set guioptions-=m
set guioptions-=T
set guioptions-=r

set laststatus=2

set undofile
set undodir=~/.vim/undo//

set clipboard=
"autocmd TextYankPost * if v:event.regname == '+' | call system('xclip -selection clipboard', @+) | endif

set number
set relativenumber
set cursorline
set ruler
set wrap

set visualbell
syntax on
colorscheme desert

set tabstop=4
set shiftwidth=4
set scrolloff=4
set ignorecase
set smartcase
set smartindent
set incsearch

set timeout
set ttimeoutlen=10

set hidden

nnoremap <silent> <C-d> <C-d>zz
nnoremap <silent> <C-u> <C-u>zz

nnoremap <silent> , <C-w><
nnoremap <silent> . <C-w>>

nnoremap <silent> <leader>s <Cmd>e #<CR>
nnoremap <silent> <leader>S <Cmd>bot sf #<CR>

nnoremap <silent> <leader>, :bprevious<CR>
nnoremap <silent> <leader>. :bnext<CR>

xnoremap <silent> J :move '>+1<CR>gv=gv
xnoremap <silent> K :move '<-2<CR>gv=gv
xnoremap <silent> < <gv
xnoremap <silent> > >gv
xnoremap <silent> aa <Esc>ggVG

inoremap <silent> <C-z> <Esc>zz
nnoremap <silent> <C-z> zz

nnoremap <silent> <leader>e :Ex<CR>
nnoremap <silent> <leader>u :UndotreeToggle<CR>

cmap w!! w !sudo tee > /dev/null %
