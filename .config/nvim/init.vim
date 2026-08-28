""""""""""""""""""""""""""""""""""""""""""""
" Variables
""""""""""""""""""""""""""""""""""""""""""""
let g:wulf_node_path = '~/.nvm/versions/node/v23.11.0/bin/node'

""""""""""""""""""""""""""""""""""""""""""""
" Custom Commands
""""""""""""""""""""""""""""""""""""""""""""
command Trim :%s/\s\+$//e
" command SpellCheck :setlocal spell spelllang=en_us
"
"clears all buffers (%bd kills all buffers, e# opens the last buffer)
command ClearBuffs :up | %bd | e#

""""""""""""""""""""""""""""""""""""""""""""
" Keymappings
""""""""""""""""""""""""""""""""""""""""""""
" Train me in the ways of Ctrl+[ for escape
:nnoremap <C-c> <Nop>
"""
" Custom
"""
nmap <silent> <Esc><Esc> :nohlsearch<CR>

"""
" CtrlSF
"""

" Quick way to type :CtrlSF
"nmap     <C-F>f <Plug>CtrlSFPrompt
"vmap     <C-F>f <Plug>CtrlSFVwordExec
"nmap     <C-F>n <Plug>CtrlSFCwordPath
"nmap     <C-F>p <Plug>CtrlSFPwordPath
"nnoremap <C-F>t :CtrlSFToggle<CR>
"inoremap <C-F>t <Esc>:CtrlSFToggle<CR>

"""
" NERDTree Config
"""
nnoremap <C-n>t :NERDTreeToggle<CR>
nnoremap <C-n>f :NERDTreeFind<CR>

"""
" COC Config
"""

" Do default action for next item.
nnoremap <silent> <space>j  :<C-u>CocNext<CR>
" Do default action for previous item.
nnoremap <silent> <space>k  :<C-u>CocPrev<CR>
" Resume latest coc list.
nnoremap <silent> <space>p  :<C-u>CocListResume<CR>

" Applying codeAction to the selected region.
" Example: `<leader>aap` for current paragraph
xmap <leader>a  <Plug>(coc-codeaction-selected)
nmap <leader>a  <Plug>(coc-codeaction-selected)

" Remap keys for applying codeAction to the current buffer.
nmap <leader>ac  <Plug>(coc-codeaction)


" These are largely unused, but I'm keeping them here for reference
" Show all diagnostics.
"nnoremap <silent> <space>a  :<C-u>CocList diagnostics<cr>
" Manage extensions.
"nnoremap <silent> <space>e  :<C-u>CocList extensions<cr>
" Show commands.
"nnoremap <silent> <space>c  :<C-u>CocList commands<cr>
" Find symbol of current document.
"nnoremap <silent> <space>o  :<C-u>CocList outline<cr>
" Search workspace symbols.
"nnoremap <silent> <space>s  :<C-u>CocList -I symbols<cr>

nmap <silent> gd <Plug>(coc-definition)
nmap <silent> gy <Plug>(coc-type-definition)
nmap <silent> gi <Plug>(coc-implementation)
nmap <silent> gr <Plug>(coc-references)

""""""""""""""""""""""""""""""""""""""""""""
" Vim Configs
""""""""""""""""""""""""""""""""""""""""""""
filetype plugin indent on
"set omnifunc=syntaxcomplete#Complete
set hidden
set tabstop=2
set softtabstop=2
set shiftwidth=2
set expandtab
set splitbelow splitright
set number relativenumber
set termguicolors
set bg=dark

colorscheme orange-moon
set listchars=eol:¬,tab:>·,trail:~,extends:>,precedes:<,space:·
"set list
set wildmenu
"set wildignore+=*/node_modules/*,*/platforms/*,*/platform-tools/*,*/www/*,*/plugins/*,*/selenium/*,*/docs/*,*/dist/*,*/out/*
set exrc
set nospell spelllang=en_us
set undodir=~/.local/share/nvim/undo
set undofile

"" netrw conigs
let g:netrw_winsize = 15
let g:netrw_banner = 0
let g:netrw_liststyle = 3
let g:netrw_browse_split = 4
let g:netrw_altv = 1

""""""""""""""""""""""""""""""""""""""""""""
" COC Config
""""""""""""""""""""""""""""""""""""""""""""
let g:coc_node_path = g:wulf_node_path

""
" Enable typescript and vetur
""
"      \ 'coc-vetur',
"      \ 'coc-svelte',

let g:coc_global_extensions = [
      \ 'coc-tsserver',
      \ 'coc-spell-checker'
\ ]
