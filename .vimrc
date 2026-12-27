set nonu
set nowrap
syntax on
"colorscheme catppuccin
colorscheme default

set ruler
set laststatus=2

set directory=$HOME/.vim/swap//
set backupdir=$HOME/.vim/backup//
set undodir=$HOME/.vim/undo//

silent! call mkdir($HOME.'/.vim/swap', 'p')
silent! call mkdir($HOME.'/.vim/backup', 'p')
silent! call mkdir($HOME.'/.vim/undo', 'p')

filetype plugin indent on

set autoindent
" set smartindent

" set linebreak
" set breakindent

set backspace=indent,eol,start
set tabstop=2
set shiftwidth=2

set expandtab

"     let l:view = winsaveview()
"     silent! %!clang-format
"     call winrestview(l:view)
" endfunction

" autocmd BufWritePre *.c,*.cpp,*.h,*.hpp,*.cc,*.cxx,*.java,*.js,*.cu call FormatWithClang()
