" Vundle setup
set nocompatible
filetype off
set rtp+=~/.vim/bundle/Vundle.vim
call vundle#begin()
Plugin 'MTDL9/vim-log-highlighting'
Plugin 'PProvost/vim-ps1'
Plugin 'VundleVim/Vundle.vim'
Plugin 'christianrondeau/vim-base64'
Plugin 'godlygeek/tabular'
Plugin 'jeetsukumaran/vim-buffergator'
Plugin 'mattn/calendar-vim'
Plugin 'mtth/scratch.vim'
Plugin 'plasticboy/vim-markdown'
Plugin 'preservim/nerdtree.git'
Plugin 'rafi/awesome-vim-colorschemes'
Plugin 'rodjek/vim-puppet'
Plugin 'tpope/vim-fugitive'
Plugin 'vim-syntastic/syntastic'
Plugin 'vimwiki/vimwiki'
call vundle#end()
" Environment variables
filetype plugin indent on
au BufWinEnter *.* silent loadview            " Loads the view for the current file
colo minimalist                               " color scheme
let g:syntastic_yaml_checkers = ['yamllint']  " Yaml linit
set backspace=indent,eol,start                " allow backspacing over everything in insert mode
set ch=1                                      " Make command line n lines high
set clipboard="*"                             " Default clipboard functionality
set complete=.,w,b,u,t,i                      " Enables the autocomplete feature in vim
set completeopt=menuone,preview               " Show completion menu even if there is only
set diffopt=horizontal                        " Displit horiz by default
set expandtab                                 " Tabs to be expanded to spaces
set foldlevel=20                              " Folds lines over n indents
set foldmethod=manual                         " Manual folding
set guifont=Consolas:h16                      " Font family and size
set guioptions=                               " Take away the stuff at the top of the gvim page
set history=1000                              " keep n lines of command line history
set incsearch                                 " find while typing search
set nobackup                                  " No dangling backup files
set nocompatible                              " use vim settings instead of vi
set noeb                                      " Error bells
set nohlsearch                                " Don't show the highlighting for search patterns
set nostartofline                             " don't jump to first character when paging
set novb                                      " Visual flash for errs
set wrap                                      " Don't wrap text; sike wrap that text
set nowritebackup                             " No dangling backup files
set number                                    " Show line and column numbers, as well as percent of file
set ruler                                     " Show line and column numbers, as well as percent of file
set sb                                        " open splits a the bottom
set shiftwidth=4                              " auto indent
set showcmd                                   " display incomplete commands
set showcmd                                   " Show partial command in status line
set showmatch                                 " Show bracket matching
set showtabline=2                             " Determins when to show tabs, 0-never, 1-more than 1, 2-always
set smarttab                                  " Cause backspace to backspace over expanded tabs
set splitright                                " vsplits open to the right
set statusline=                               " empty status line                        
set statusline+=%-10.3n\                      " buffer number
set statusline+=%-14(%l,%c%V%)                " line, character
set statusline+=%<%P                          " file position
set statusline+=%=                            " right align remainder
set statusline+=%f\                           " filename
set statusline+=%h%m%r%w                      " status flags
set statusline+=0x%-8B                        " character value
set statusline+=\[%{strlen(&ft)?&ft:'none'}]  " file type
set tabstop=4                                 " n character tabs and indents
set tags=./tags,tags;                         " Where to Look for a tag file
set viminfo='10,%,!                           " viminfo settings
set wildmode=list:longest,list:full           " one tag. show file matches for completion
let g:vimwiki_list = [{'path': "Documents/vimwiki"},{'path': "Documents/Book"}]
highlight Cursor guifg=white guibg=black
highlight iCursor guifg=white guibg=steelblue
set guicursor=n-v-c:block-Cursor
set guicursor+=i:ver100-iCursor
set guicursor+=n-v-c:blinkon0
set guicursor+=i:blinkwait10
syntax enable                                 " Set up syntax highlighting, etc
" Mappings
nnoremap <silent> <Space> :set hlsearch!<CR>
map <LEADER>et :tabnew<CR>
map <LEADER>ss :Scratch<CR>
" Yank file location, name or directory to system register
map <LEADER>yl :let @*=expand("%:p")<CR>
map <LEADER>yf :let @*=expand("%:t")<CR>
map <LEADER>yd :let @*=expand("%:h")<CR>
" Toggle spell check
map <LEADER>zz :setlocal spell spelllang=en_us<CR>
map <LEADER>z :setlocal nospell<CR>
" VimWiki mappings
autocmd FileType vimwiki nnoremap <buffer> <C-F5> :VimwikiAll2HTML<CR>
autocmd FileType vimwiki nnoremap <buffer> <C-S-F5> :Vimwiki2HTMLBrowse<CR>
autocmd FileType vimwiki nnoremap <buffer> <C-F6> :VimwikiTOC<CR>
autocmd FileType vimwiki nnoremap <buffer> <C-F7> :VimwikiGenerateLinks<CR>
autocmd FileType vimwiki nnoremap <buffer> <C-F8> :VimwikiGenerateTagLinks<CR>
autocmd FileType vimwiki nnoremap <buffer> <C-S-F8> :VimwikiRebuildTags!<CR>
autocmd FileType vimwiki nnoremap <buffer> <C-F11> :VimwikiDiaryPrevDay!<CR>
autocmd FileType vimwiki nnoremap <buffer> <C-F12> :VimwikiDiaryNextDay!<CR>
" Recording mappings
map <F5> :normal @q<cr>
map <F6> :normal @w<cr>
map <F7> :normal @e<cr>
map <F8> :normal @r<cr>
" NERDTree mappings
map <LEADER>nn :NERDTree<CR>
map <LEADER>nt :NERDTreeToggle<CR>
map <LEADER>nf :NERDTreeFind<CR>
" Custom window mappings
map <RIGHT> <C-w>>
map <LEFT> <C-w><
map <UP> <C-w>-
map <DOWN> <C-w>+
map <C-H> <C-w>h600<C-W>>
map <C-J> <C-w>j<C-W>_
map <C-K> <C-w>k<C-W>_
map <C-L> <C-w>l600<C-W>>
map <C-L> <C-w>l600<C-W>>
" Move betewen tags
map <F12> :tn<cr>
map <F11> :tp<cr>
" Formatting and linting
map <LEADER>xml :silent %!xmllint --encode UTF-8 --format -
map <LEADER>json :%!python -m json.tool<cr>
" Custom functions
" fun! Function()
"   exe 'Scratch'
"   normal ggdG
"   exe 'command'
" endfun
" command! -nargs=0 Function call Function()
" map <LEADER>md :Function<cr>
