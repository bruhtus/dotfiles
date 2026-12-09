" trim extra whitespace at the end of line

function! s:trim_trailing_whitespace() abort
  let l:save = winsaveview()
  keepjumps keeppatterns %s/\s\+$//e
  call winrestview(l:save)
  unlet l:save
endfunction

" also check plugin/defaults.vim
function! s:detect_tws() abort
  let l:large_file = 100 * 1024 * 1024

  " prevent detect trailing whitespace if file size is more than 100 mb
  if getfsize(expand('<afile>')) >= l:large_file ||
        \ @% =~# '.*\.csv\|COMMIT_EDITMSG' ||
        \ !empty(&buftype)
    return
  endif

  let b:trailing_whitespace = search('\s\+$', 'nw')
endfunction

command! TrimWSExec call s:trim_trailing_whitespace()
command! TrimWSOnB let b:trim_trailing_whitespace = 1
command! TrimWSOnG let g:trim_trailing_whitespace = 1
command! TrimWSOffB let b:trim_trailing_whitespace = 0
command! TrimWSOffG let g:trim_trailing_whitespace = 0

augroup no_trailing_whitespace
  autocmd!
  autocmd BufRead,BufWritePost * call s:detect_tws()

  " prevent trimming trailing whitespace if there is a trailing whitespace in
  " the file, even if we set trim_trailing_whitespace variable to 1.
  " this is to prevent unintentional changes, and if we want to trim the
  " whitespace, we can use the command TrimWSExec.
  " Note: do not trim whitespace in viminfo file, it's dangerous!
  autocmd BufWritePre *
        \ if get(
        \   b:,
        \   'trim_trailing_whitespace',
        \   get(g:, 'trim_trailing_whitespace', 1)
        \ )
        \ && !get(b:, 'trailing_whitespace') |
        \   call s:trim_trailing_whitespace() |
        \ endif
augroup END
