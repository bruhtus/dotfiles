if !has('nvim') | execute "set <M-v>=\ev" | endif
nnoremap <buffer> <silent> <M-v> :<C-u>call b:filebeagle_directory_viewer.visit_target('leftabove vsplit', 0)<CR>
