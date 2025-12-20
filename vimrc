" set nocompatible              " be iMproved, required
" filetype off                  " required
" set rtp+=~/.vim/bundle/Vundle.vim

" call vundle#begin()
" Plugin 'VundleVim/Vundle.vim'
" Plugin 'tpope/vim-dispatch'
" call vundle#end()            " required
" filetype plugin indent on    " required

" Use make by default (change this to your build command if needed)
set makeprg=make

" windows management to mimic emacs Ctrl-X commands
nnoremap <silent> <C-x>1 :only<CR>
nnoremap <silent> <C-x>2 :split<CR>
nnoremap <C-x>f :w<CR>:edit <C-R>=expand("%:p:h")<CR>

" Make up windows to emacs Ctrl-X o
nnoremap <silent> <C-x>o <C-W>w
" Make down windows to emacs Ctrl-X n
nnoremap <silent> <C-x>n <C-W>j

function! s:RunMakeWithEdit() abort
let l:default = get(g:, 'last_make_args', 'make -C ~/work/performance check')
let l:args = input('', l:default)
let g:last_make_args = l:args
execute 'silent!'.l:args
if len(getqflist()) > 0
execute 'botright copen 10' | execute 'cfirst'
endif
endfunction

" Map to call the function (change key as you like)
nnoremap <silent> <C-c>c :w<CR>:call <SID>RunMakeWithEdit()<CR>

" Jump to next error with Ctrl-C n
nnoremap <C-C>n :cnext<CR>
nnoremap <silent> <C-C>p :if len(getqflist()) > 0 \| botright copen 10 \| cfirst \| else \| echo "Quickfix list is empty" \| endif<CR>
