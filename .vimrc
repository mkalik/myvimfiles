call plug#begin()
"editor config
Plug 'editorconfig/editorconfig-vim'
"java syntax
Plug 'uiiaoo/java-syntax.vim'
"cpp enhanced syntax
Plug 'octol/vim-cpp-enhanced-highlight'
"ALE
Plug 'dense-analysis/ale'
"airline
Plug 'vim-airline/vim-airline'
Plug 'vim-airline/vim-airline-themes'
"NERDtree
Plug 'https://github.com/preservim/nerdtree.git'
"NERDtree icons
Plug 'ryanoasis/vim-devicons'
"surround
Plug 'https://github.com/tpope/vim-surround.git'
"ragtag
Plug 'https://github.com/tpope/vim-ragtag.git'
"colorizer
Plug 'https://github.com/lilydjwg/colorizer.git'
"enhanced lang syntax
Plug 'sheerun/vim-polyglot'
"vim comments
Plug 'https://github.com/tpope/vim-commentary.git'
"js libraries syntax
" Plug 'git@github.com:othree/javascript-libraries-syntax.vim.git'
" vim-javascript
" Plug 'https://github.com/pangloss/vim-javascript.git'
"Rainbow brackets
Plug 'luochen1990/rainbow'
"tagalong
Plug 'https://github.com/AndrewRadev/tagalong.vim.git'
"emmet
Plug 'mattn/emmet-vim'
" Plug 'mhartington/oceanic-next'
Plug 'haishanh/night-owl.vim'
call plug#end()


syntax enable
set noshowmode
set showtabline=1
set splitbelow
set nuw=4
set scl=number
set smartindent
filetype indent plugin on
set backspace=indent,eol,start
set ruler
set wildmenu
set wildmode=longest,list,full
set noconfirm
set laststatus=2
set nobackup
set noswapfile
set showmode
set showmatch
set incsearch
set shiftwidth=4
set tabstop=4
set softtabstop=-1
set expandtab
set cmdheight=1
set wrap
set textwidth=0
set wrapmargin=0
set nospell
set smartcase
autocmd FileType text setlocal spell
" syn match myExCapitalWords +\<[A-Z]\w*\>+ contains=@NoSpell
set nolazyredraw
set scrolloff=10
set belloff=all
set hidden
set gcr=n:blinkwait0
set autochdir
set nocompatible
set number
set hls!
"cursor
set cursorline
set cursorlineopt=number,line
set splitright
set formatoptions+=jcoql
set fillchars+=vert:\|
colorscheme night-owl
set termguicolors
set termwinsize=10x0
" set ttymouse=
set mouse=
"easier window navigation. can simply control and hjkl into a window
"normal
"=========================================================================================="
"[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[""Remaps""]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]"
"=========================================================================================="
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-h> <C-w>h
nnoremap <C-l> <C-w>l
"everyother mode
tnoremap <C-j> <C-w>j
tnoremap <C-k> <C-w>k
tnoremap <C-h> <C-w>h
tnoremap <C-l> <C-w>l
"allow for easier buffer movement
nnoremap <C-N> :bnext<CR>
nnoremap <C-P> :bprev<CR>
"copy and paste from reg
vmap <leader>y "+y
nmap <leader>p "+p
"disables arrow keys in all modes
for key in ['<Up>', '<Down>', '<Left>', '<Right>']
  exec 'noremap' key '<Nop>'
  exec 'inoremap' key '<Nop>'
  exec 'cnoremap' key '<Nop>'
endfor
"open vimrc
nnoremap <Leader>$ <Cmd>vsplit $MYVIMRC<Cr>
"so vimrc
nnoremap <Leader>so <Cmd>so $MYVIMRC<Cr>

"delete word then insert mode
nnoremap <Leader>r dwi
"=========================================================================================="
"[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[""Plugins""]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]"
"=========================================================================================="
"NERDTREE---
"refresh
" nmap <Leader>r :NERDTreeRefreshRoot <CR>
let NERDTreeShowHidden=1
"toggles nerdtree:
map <C-t> :NERDTreeToggle<CR>
"auto change nerdtree to dir of opened file
augroup DIRCHANGE
    au!
    autocmd DirChanged global :NERDTreeCWD
augroup END
 "closes vim if nerdtree is the only thing open
autocmd BufEnter * if winnr('$') == 1 && exists('b:NERDTree') && b:NERDTree.isTabTree() | quit | endif
" has nerdtree act like netrw
 let NERDTreeHijackNetrw=1
"minimal nerdtree
let NERDTreeMinimalUI=1
" Start NERDTree when Vim is started without file arguments.
" autocmd StdinReadPre * let s:std_in=1
" autocmd VimEnter * if argc() == 0 && !exists('s:std_in') | NERDTree | endif

"vim tagalong
let g:tagalong_filetypes = ['html', 'javascript']

"colorizer
let g:colorizer_startup = 0

"polyglot
" let g:polyglot_disabled = ["javascript"]

""emmet stuff
let g:user_emmet_mode='nv'
let g:user_emmet_install_global = 1
let g:emmet_html5 = 1
" autocmd Filetype html,css EmmetInstall
let g:user_emmet_leader_key = '<C-e>'
let g:user_emmet_expandabbr_key='<Tab>'

"ALE stuff----
"ALEInfo window display
let g:ale_info_default_mode = 'echo'
"floating previews
" let g:ale_floating_preview = 1
"show on status line
let g:ale_lint_on_insert_leave = 1
"errors in colunmns
let g:ale_sign_column_always = 1
"symbols for errors and warnings
let g:ale_sign_error = '>>'
let g:ale_sign_warning ='|'
"linter for ALE
" let g:ale_javascript_prettier_options = '--config-precedence=file-override'
" let g:ale_completion_enabled = 1
let g:ale_linters_explicit = 1
let g:ale_linters = {
\ 'java' : ['javac'],
\ 'javascript' : ['eslint'],
\ 'typecript' : ['eslint'],
\ 'json': ['eslint'],
\ 'css' :['stylelint'],
\ 'cpp' :['cppcheck'],
\ 'c' :['cppcheck'],
\ 'python': ['ruff'],
\}
" \ 'html': ['eslint'],
au BufNewFile,BufRead *.ejs set filetype=html
let g:ale_fixers = {
\ 'java':['uncrustify'],
\ 'javascript' : ['prettier'],
\ 'typescript' : ['prettier'],
\ 'json':['prettier'],
\ 'python' : ['black'],
\ 'html' : ['prettier'],
\ }

" // Source - https://stackoverflow.com/a/7536999
" // Posted by tomaszkubacki
" // Retrieved 2026-11-22, License - CC BY-SA 3.0
"\ 'cpp' :['astyle', 'uncrustify'],
let g:ale_fix_on_save = 1
let g:ale_java_javac_executable = 'C:\Program Files\Java\jdk-25.0.2\bin\javac.exe'

let g:netrw_winsize = -28
let g:netrw_liststyle = 3
let g:netrw_browse_split = 4
let g:netrw_altv = 1

" Toggle Vexplore with Ctrl-O
function! ToggleVExplorer()
    if exists("t:expl_buf_num")
        let expl_win_num = bufwinnr(t:expl_buf_num)
        let cur_win_num = winnr()

        if expl_win_num != -1
            while expl_win_num != cur_win_num
                exec "wincmd w"
                let cur_win_num = winnr()
            endwhile

            close
        endif

        unlet t:expl_buf_num
    else
         Vexplore
         let t:expl_buf_num = bufnr("%")
    endif
endfunction

map <silent> <C-O> :call ToggleVExplorer()<CR>

"for NERDTREE intergration
let g:airline#extensions#nerdtree_statusline = 1
"for airline statusline
":nohl a good command to remove highlights

" autocmd InsertEnter,Insertleave * set cul!



au BufWinEnter * if &buftype =='terminal'
            \| setlocal mouse=a
			\| setlocal twsl=3000
            \|endif
" term_start({ 'term_finish' : 'open',  'term_opencmd' : 'call setbufvar(%d, "&buftype", "")' })

"rainbow brackets

let g:rainbow_active= 1

"various commands---
"open current file in explorer
nmap <C-s> :!start .<CR>

"find syntax for something under cursor
" Show syntax highlighting groups for word under cursor
nmap <leader>z :call <SID>SynStack()<CR>
function! <SID>SynStack()
  if !exists("*synstack")
    return
  endif
  echo map(synstack(line('.'), col('.')), 'synIDattr(v:val, "name")')
endfunc
""auto reload vimrc
"augroup myvimrchooks
"    au!
"    autocmd bufwritepost .vimrc source $MYVIMRC
"augroup END

"deletes trailing whitespace on save
autocmd BufWritePre * :%s/\s\+$//e
"fixes an issue with nerdtree and closed buffers
"nnoremap \d :bp<cr>:bd #<cr>
nnoremap <leader>q :bp<cr>:bw #<cr>

"=========================================================================================="
"{[[[[[[[[[[[[[[[[[[[[[[[[""Various color changes"]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]"
"=========================================================================================="
hi Normal guifg=#d1d6c0 guibg=#001116
hi NonText guifg=NONE guibg=#001116
hi link EndOfbuffer NonText
hi Todo guifg=#ffb347 guibg=NONE gui=undercurl cterm=underline
hi Error guifg=#ed2939 guibg=NONE gui=NONE cterm=underline
hi clear SpellBad
hi SpellBad guifg=#ffefd5 cterm=underline
hi Special guifg=#ff4500
hi SpellCap guifg=NONE gui=undercurl cterm=underline guifg=#d1d6c0
hi Delimiter guifg=#FFA600
hi SpecialChar guifg=#d182ff
hi Conditional guifg=#fff600
hi Boolean guifg=#ffa089
hi Repeat guifg=#ffa500
hi Keyword guifg=#67da65
hi Character guifg=#ff4500
hi Number guifg=#cb4154
hi link Number Float
hi link Number Boolean
hi Function guifg=#00ffef
hi Identifier guifg=#a8e4ff
hi link vimVar Identifier
hi Label guifg=#9efd38
hi Statement guifg=#7fff00
hi Operator guifg=#fcc200
hi Structure guifg=#7b68ee
hi LineNr guifg=#688e8a guibg=#001116
hi CursorLineNr guifg=#fcc200
hi IncSearch guifg=#001116 guibg=#ccf1ff
hi Folded gui=underline guifg=#53857c
"vim airline stuff
"
"=========================================================================================="
"[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[""Airline""]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]"
"=========================================================================================="
"airline extension
let g:airline_extensions = [ 'branch', 'tabline', 'wordcount']
"for airline sections
let g:airline#extensions#default#layout = [
\ [ 'a', 'b', 'c' ],
\ [ 'x', 'y', 'z']
\ ]
"word count
let g:airline#extensions#wordcount#enabled = 1
let g:airline#extensions#wordcount#formatter#default#fmt = 'wc: %s'
"files for word count
let g:airline#extensions#wordcount#filetypes =
            \['text', 'markdown']
"congifgures how a file will show up in bufferlist
let g:airline#extensions#tabline#show_buffers = 1
let g:airline#extensions#tabline#fnamecollapse = 1
let g:airline#extensions#bufferline#enabled = 1
"shows a truncated file path in tabline
let g:airline#extensions#tabline#formatter = 'short_path'
"buffer indexes in tabline
let g:airline#extensions#tabline#buffer_idx_mode = 1
let g:airline_section_c = '%t'
let g:airline#extensions#whitespace#enabled = 0
" let g:airline_powerline_fonts = 1
set encoding=UTF-8
let g:airline#extensions#tabline#enabled = 1
if !exists('g:airline_symbols')
    let g:airline_symbols = {}
endif
let g:airline_section_error = ''
"unicode symbols
let g:airline_left_sep = ''
let g:airline_right_sep = ''
let g:airline_symbols.linenr = '¶'
let g:airline_symbols.branch = '@'
let g:airline_symbols.paste = 'P'
let g:airline_symbols.whitespace = 'W'
" airline symbols
let g:airline_left_alt_sep = '❱'
let g:airline_right_alt_sep = '❰'
let g:airline_symbols.branch = ''
let g:airline_symbols.readonly = 'R:'
let g:airline_symbols.maxlinenr = 'ᵻ '
let g:airline_symbols.linenr = ' ➜ '
let g:airline_symbols.dirty='*'
"--------
"allowing for vimfugitive integration
" let g:airline#extensions#branch#enabled = 1
" let g:airline#extensions#branch#empty_message = ''
" let g:airline#extensions#branch#vcs_checks = ['untracked', 'dirty']

"=========================================================================================="
"Used to install vim plug on a fresh vim installation.Must have valid git configuration
"=========================================================================================="
" let data_dir = has('nvim') ? stdpath('data') . '/site' : '~/.vim'
" if empty(glob(data_dir . '/autoload/plug.vim'))
"   silent execute '!curl -fLo '.data_dir.'/autoload/plug.vim --create-dirs  https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
"   autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
" endif
