let data_dir = '~/.vim'
if empty(glob(data_dir . '/autoload/plug.vim'))
	silent execute '!curl -fLo '.data_dir.'/autoload/plug.vim --create-dirs  https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
	autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif

call plug#begin()

Plug 'tpope/vim-sensible'
Plug 'tpope/vim-dispatch'
Plug 'tpope/vim-fugitive'
Plug 'lervag/vimtex', { 'tag': 'v2.15' }

Plug 'sheerun/vim-polyglot'
Plug 'prabirshrestha/vim-lsp'
Plug 'SirVer/ultisnips'
Plug 'thomasfaingnaert/vim-lsp-snippets'
Plug 'thomasfaingnaert/vim-lsp-ultisnips'
Plug 'mattn/vim-lsp-settings'
Plug 'prabirshrestha/asyncomplete.vim'
Plug 'drsooch/gruber-darker-vim'
Plug 'chriskempson/base16-vim'
Plug 'instant-markdown/vim-instant-markdown', {'for': 'markdown', 'do': 'npm install'}
Plug 'iamcco/markdown-preview.nvim', { 'do': 'cd app && npx --yes yarn install' }
Plug 'rktjmp/lush.nvim'
Plug 'zenbones-theme/zenbones.nvim'
Plug 'webhooked/kanso.nvim'
Plug 'https://codeberg.org/turysaz/vim-zenmode.git'
Plug 'AlessandroYorba/Alduin'
Plug 'jalvesaq/cmp-vim-r'
Plug 'jalvesaq/Nvim-R'
Plug 'mattn/emmet-vim'
Plug 'ficd0/ashen.nvim'
Plug 'sainnhe/gruvbox-material'

Plug 'jlanzarotta/colorSchemeExplorer'
" Plug 'drjam2005/kitty-sync.vim'
Plug 'drjam2005/vim-setmake.vim'
Plug 'drjam2005/dired.vim'
Plug 'kaarmu/typst.vim'

call plug#end()

inoremap <C-Space> <C-x><C-o><C-n><C-n>
inoremap <C-@> <C-x><C-o><C-n><C-n>
let g:netrw_keepdir = 0
function! TermHere()
    let l:dir = &filetype ==# 'netrw' ? b:netrw_curdir : getcwd()

    split
    let l:termwin = win_getid()

    call term_start(&shell, {
        \ 'curwin': 1,
        \ 'cwd': l:dir,
        \ 'exit_cb': function('TermExit', [l:termwin])
        \ })
endfunction

function! TermExit(winid, job, status)
    if win_id2win(a:winid) != 0
        call win_execute(a:winid, 'quit!')
    endif
endfunction

command! Term call TermHere()

let g:lsp_signature_help_enabled = 0
let g:lsp_signature_help_delay = 0
let g:lsp_peek_definition_enabled = 0

let g:asyncomplete_auto_completeopt = 0
set completeopt+=menuone
let g:lsp_show_message_request_enabled = 0

nnoremap gd :LspDefinition<CR>
nnoremap gr :LspReferences<CR>
nnoremap K :LspHover<CR>

autocmd FileType * setlocal omnifunc=lsp#complete

inoremap <expr> <CR> pumvisible() && complete_info(["selected"]).selected >= 0 ? "\<C-y>" : "\<CR>"

" vimtex
let g:vimtex_view_method = 'zathura'
let g:vimtex_view_forward_search_on_start = 0
let g:vimtex_compiler_latexmk = { 'aux_dir' : '/home/james/.texfiles', 'build_dir': 'out'}

let g:lsp_document_highlight_enabled = 0
let g:lsp_diagnostics_virtual_text_enabled = 0
let g:lsp_diagnostics_highlights_enabled = 1
let g:lsp_diagnostics_highlights_insert_mode_enabled = 0
let g:lsp_diagnostics_float_insert_mode_enabled = 0

function! ToggleLspDiagnosticHighlights() abort
    let g:lsp_diagnostics_highlights_enabled = !get(g:, 'lsp_diagnostics_highlights_enabled', 1)
    if g:lsp_diagnostics_highlights_enabled
        call lsp#internal#diagnostics#highlights#_enable()
    else
        call lsp#internal#diagnostics#highlights#_disable()
    endif
    echo 'LSP diagnostic highlights ' . (g:lsp_diagnostics_highlights_enabled ? 'enabled' : 'disabled')
endfunction
command! LspToggle call ToggleLspDiagnosticHighlights()
command! LspToggleErrorHighlights LspToggle

syntax on
set hidden
set wrap!
set relativenumber
set number
set shiftwidth=4
set tabstop=4
set softtabstop=4
set scrolloff=4
set signcolumn=no
set autochdir
" set noautochdir

function! s:ApplyGruberHighlights() abort
    highlight Normal guibg=NONE ctermbg=NONE
    " highlight NormalNC guibg=NONE ctermbg=NONE
    hi StatusLine   gui=NONE guifg=#d0d0d0 guibg=#1c1c1c
    hi StatusLineNC gui=NONE guifg=#707070 guibg=#121212
    hi netrwMarkFile guibg=#ffd700 guifg=#000000 ctermbg=Yellow ctermfg=Black gui=bold cterm=bold
    " hi Macro guifg=#777777
    hi PreProc guifg=#777777
    hi LineNr ctermbg=NONE ctermfg=gray guibg=NONE guifg=#808080
    hi VertSplit cterm=NONE term=NONE ctermbg=NONE guibg=NONE guifg=#676767
    hi EndOfBuffer ctermbg=NONE guibg=NONE
    hi Function guifg=#dddddd ctermfg=15
    hi LspErrorHighlight   gui=underline cterm=underline guifg=#bb6c6b guibg=NONE
    hi LspWarningHighlight gui=underline cterm=underline guifg=#BBBE7B guibg=NONE
    " hi cppSTLvariable guifg=#ffffff
endfunction

augroup GruberHighlights
    autocmd!
    autocmd ColorScheme GruberDarker,GruberDarkerTTY call <SID>ApplyGruberHighlights()
augroup END

if $TERM ==# 'linux'
    set notermguicolors
    " Set the palette size before vim-sensible can change it and reload the theme.
    set t_Co=16
    colorscheme GruberDarkerTTY
elseif exists('$KITTY_WINDOW_ID')
    set termguicolors
    colorscheme GruberDarker
else
    set notermguicolors
    colorscheme GruberDarkerTTY
endif

let mapleader = " "
nnoremap <leader>ld :LspToggle<CR>
autocmd FileType c,cpp,python,javascript setlocal path+=**
filetype plugin on
let g:instant_markdown_slow = 1
let g:instant_markdown_autostart = 0
let g:instant_markdown_allow_unsafe_content = 1
let g:instant_markdown_allow_external_content = 1
let g:instant_markdown_logfile = '/tmp/instant_markdown.log'
let g:instant_markdown_autoscroll = 1
let g:instant_markdown_port = 8888

let g:kitty_sync_fallback_theme_path = '~/.config/kitty/fallback-theme.conf'
let g:kitty_sync_current_theme_path = '~/.config/kitty/current-theme.conf'
let g:kitty_sync_apply_live = 1
let g:kitty_sync_mute_strength = 0.65
let g:kitty_sync_fallback_background = '#050505'
let g:kitty_sync_startup_delay = 100
let g:kitty_sync_apply_live = 0
