# Created by newuser for 5.9

if [[ -o login && -n "$SSH_CONNECTION" && -z "$TMUX" ]]; then
	  exec tmux new -A -s main
	  exit
fi

export PATH=$PATH:/home/ubuntu/.local/bin
export PATH=$PATH:/usr/local/bin

[ -f ~/.zsh_aliases ] && source ~/.zsh_aliases

eval "$(~/.local/bin/mise activate zsh)"
eval "$(oh-my-posh init zsh --config ~/.config/ohmyposh/theme.omp.json)"

# echo fastfetch

echo
fastfetch
for x in {1..3}; do echo; done

