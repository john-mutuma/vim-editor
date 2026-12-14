# ~/.zprofile — runs once per login shell (new terminals)
# Homebrew (linuxbrew) environment: puts brew tools (eza, bat, fd, delta,
# neovim, fzf, ...) on PATH before .zshrc aliases resolve them.
eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
