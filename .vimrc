let &t_SI = "\e[5 q"           " insert: blinking beam
let &t_EI = "\e[1 q"           " normal: blinking block
let &t_SR = "\e[3 q"           " replace: blinking underline
let &t_ti .= "\e[1 q"          " on vim start: block
let &t_te .= "\e[5 q"          " on vim exit: beam

autocmd VimLeave * silent !printf '\e[5 q'
