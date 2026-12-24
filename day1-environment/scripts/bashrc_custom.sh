    . /etc/bash_completion
  fi
fi

# --- Day 1 Linux Phase 1 Customizations ---
# 1. Add ~/bin to PATH
if [ -d "$HOME/bin" ] && [[ ":$PATH:" != *":$HOME/bin:"* ]]; then
    export PATH="$HOME/bin:$PATH"
fi

# 2. Colorful Prompt (PS1): [user@host current_dir]$
export PS1='\[\e[1;32m\]\u@\h\[\e[0m\]:\[\e[1;34m\]\w\[\e[0m\]\$ '

# 3. Custom ls file colors (LS_COLORS)
# di = directories (blue 34), *.txt = white (37), images = violet/magenta (35), pdf/docx = green (32)
export LS_COLORS="di=1;34:*.txt=0;37:*.jpg=1;35:*.jpeg=1;35:*.png=1;35:*.gif=1;35:*.webp=1;35:*.pdf=1;32:*.docx=1;32"
alias ls='ls --color=auto'

# 4. Handy Aliases
alias ll='ls -alFh'
alias cls='clear'
alias update='sudo apt update && sudo apt upgrade -y'
