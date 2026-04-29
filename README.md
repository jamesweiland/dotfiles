# Dotfiles Repository Setup

I followed [this tutorial](https://www.atlassian.com/git/tutorials/dotfiles) to set up my dotfiles repo

To install the config onto a new machine, make sure to commit the dotfiles alias to your `.bashrc`

```
echo "alias dotfiles=/usr/bin/git --git-dir=$HOME/.cfg/ --work-tree=$HOME'" >> ~/.bashrc
source ~/.bashrc
```

The rest of the installation instructions are in the tutorial. Remember to install git first.

# Configurations

The repository contains configs for [wezterm](https://wezterm.org/index.html) and [neovim](https://neovim.io/). The neovim setup is focused mainly for Python/Typescript work. Maybe someday I will do a detailed breakdown of my setup.

I made these configs to work on Ubuntu 24.04, but some options might work better on different systems (specifically, the wezterm windows decorations).
