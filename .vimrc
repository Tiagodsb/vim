"map <silent> <C-E>:Lexplore<CR> 
let mapleader = " "

nnoremap <Leader>e :Lexplore<CR>
nnoremap <Leader>q :q<CR>

" termguicolors
if has('termguicolors')
    set termguicolors
else
    set t_Co=256
endif

filetype plugin indent on
syntax on
set mouse=a
set encoding=utf-8
set title
set splitbelow
set splitright
set backspace=indent,eol,start
set noerrorbells
set confirm
set hidden
set path=.,**
set noswapfile
set nobackup
set undodir=~/.vim/undodir
set undofile
set nowrap
set linebreak
set nolist
set listchars=tab:>-,space:·
set number
set relativenumber
set scrolloff=2
set cursorline
set wildmenu
set wildmode=longest,full
set wildoptions=pum
colorscheme habamax
hi Normal guibg=NONE ctermbg=NONE
hi CursorLine guibg=#202130
hi Comment cterm=italic gui=italic
hi Visual guifg=NONE guibg=#303140
let &t_SI="\e[6 q"
let &t_EI="\e[2 q"
set autoindent
set smartindent
set expandtab
set tabstop=4
set softtabstop=4
set shiftwidth=4
set ignorecase
set smartcase
set incsearch
set hls
let @/=""
set laststatus=2
set completeopt=menuone,longest
set shortmess+=c
set spelllang=pt_br,en
set nospell
set foldmethod=manual

"save folds
set viewoptions=cursor,folds,slash,unix

augroup save_folds
    autocmd!
    autocmd BufWinLeave * mkview
    autocmd BufWinEnter * silent! loadview
augroup END

set textwidth=80

set clipboard=unnamedplus
vnoremap <C-c> y
nnoremap <C-v> p
inoremap <C-v> <C-r>+

" statusbar
set noshowmode

hi statusline   cterm=NONE ctermfg=0 ctermbg=7   guibg=#C1C2D0
hi statuslinenc cterm=NONE ctermfg=0 ctermbg=240 guibg=#616270

augroup ModeEvents
    autocmd!
    au InsertEnter * hi statusline cterm=NONE ctermfg=0 ctermbg=10 guibg=#7BC86F
    au InsertLeave * hi statusline cterm=NONE ctermfg=0 ctermbg=7 guibg=#C1C2D0
    au ModeChanged *:[vV\x16]* hi statusline cterm=NONE ctermfg=0 ctermbg=13 guibg=#C990DC
    au ModeChanged [vV\x16]*:* hi statusline cterm=NONE ctermfg=0 ctermbg=7 guibg=#C1C2D0
augroup end

function! LoadStatusLine()

    let g:left_sep='|'
    let g:right_sep='|'

    let g:currentmode={
        \ 'n'  : 'Normal',
        \ 'no' : 'Normal-Operator Pending',
        \ 'v'  : 'Visual',
        \ 'V'  : 'V-Line',
        \ '^v' : 'V-Block',
        \ 's'  : 'Select',
        \ 'S'  : 'S-Line',
        \ '^S' : 'S-Block',
        \ 'i'  : 'Insert',
        \ 'R'  : 'Replace',
        \ 'Rv' : 'V-Replace',
        \ 'c'  : 'Command',
        \ 'cv' : 'Vim Ex',
        \ 'ce' : 'Ex',
        \ 'r'  : 'Prompt',
        \ 'rm' : 'More',
        \ 'r?' : 'Confirm',
        \ '!'  : 'Shell',
        \ 't'  : 'Terminal'
        \}
    set statusline=\ %{toupper(g:currentmode[mode()])}
    set statusline=\ %{toupper(mode())}
    set statusline+=\ %{left_sep}
    set statusline+=\ %n
    set statusline+=\ %{left_sep}
    set statusline+=\ %f%m\ %y
    set statusline+=\ %{left_sep}
    set statusline+=\ %{&ff}\ %{&fenc!=''?&fenc:&enc}
    set statusline+=\ %{left_sep}
    set statusline+=\ %=
    set statusline+=\ %{right_sep}
    set statusline+=\ %l/%L,%v
    set statusline+=\ %{right_sep}
    set statusline+=\ %P\
endfunction
call LoadStatusLine()
