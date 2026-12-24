#
# ~/.bashrc
#

export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH
export XDG_DATA_DIRS='/var/lib/flatpak/exports/share:/home/dog/.local/share/flatpak/exports/share:/usr/local/share:/usr/share'

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='[\u@\h \W]\$ '

eval "$(starship init bash)"

alias zed='zeditor'
alias v='nvim'
alias nconf='cd ~/.config/nvim/ && nvim .'
alias search='yay --noconfirm --needed'
alias get='yay -S --noconfirm --needed'
