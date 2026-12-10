if exists("g:neovide")
    let g:neovide_padding_top = 15
    let g:neovide_opacity = 0.2
endif
augroup statusline
  autocmd User CocStatusChange redrawstatus
augroup END
