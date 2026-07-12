" Minimal vimrc: line numbers, spaces, and predictable indentation.
" The file is intentionally small and has no plugin manager.
set nocompatible
set encoding=utf-8
set fileencoding=utf-8
set backspace=indent,eol,start
set number
set norelativenumber
set ruler
set showcmd
set laststatus=2
set wildmenu
set incsearch
set hlsearch
set ignorecase
set smartcase
set tabstop=4
set shiftwidth=4
set softtabstop=4
set expandtab
set autoindent
set smartindent
set breakindent
set wrap
set linebreak
set scrolloff=4
set sidescrolloff=8
set splitbelow
set splitright
set noerrorbells
set visualbell
set t_vb=
set updatetime=300
set timeoutlen=500
set hidden
set confirm
set undofile
set undodir=~/.vim/undo//
if !isdirectory(expand('~/.vim/undo'))
  call mkdir(expand('~/.vim/undo'), 'p')
endif
set directory=~/.vim/swap//
if !isdirectory(expand('~/.vim/swap'))
  call mkdir(expand('~/.vim/swap'), 'p')
endif
syntax enable
filetype plugin indent on
set list
set listchars=tab:>-,trail:.,extends:>,precedes:<
set nomodeline
set statusline=%f\ %y\ %m\ %r\ %=%l:%c
nnoremap <leader>w :write<CR>
nnoremap <leader>q :quit<CR>
nnoremap <leader>h :nohlsearch<CR>
function! StripTrailingWhitespace() abort
  let l:save = winsaveview()
  keeppatterns %s/\s\+$//e
  call winrestview(l:save)
endfunction
augroup vim_basics
  autocmd!
  autocmd BufWritePre * call StripTrailingWhitespace()
augroup END
set background=dark
highlight Comment ctermfg=244
highlight LineNr ctermfg=240
