" vim-filebeagle config

let g:filebeagle_suppress_keymaps = 1
let g:filebeagle_show_parent = 0
nnoremap <expr> <silent> -
      \ (empty(&buftype) ?
      \ ":FileBeagleBufferDir" :
      \ ":echo 'filebeagle can not open on non-normal buffer'")
      \ . "<CR>"
