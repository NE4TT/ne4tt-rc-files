#!/bin/bash

# Remove all symbolic links

################################
# .config files
################################
# Alacritty
##
rm ~/.config/alacritty/alacritty.toml

##
# Bash
##
rm ~/.config/bash/.bash_profile
rm ~/.config/bash/.bashrc

##
# VSCode / COC Vetur
##
rm ~/.config/Code/User/snippets/vetur/snippets/typescript-class-component.vue

###
# Cowsay
###
rm -rf ~/.config/cowsay

##
# Fontconfig
##
rm ~/.config/fontconfig/conf.d/99-monofur-openmoji.conf
rm ~/.config/fontconfig/conf.d/99-ibm-3270-semi-condensed-symbola.conf
rm ~/.config/fontconfig/conf.d/99-noto-mono-symbola.conf
rm ~/.config/fontconfig/conf.d/99-comic-code-symbols.conf
rm ~/.config/fontconfig/conf.d/99-fira-book.conf

###
# NCSpot
##
rm ~/.config/ncspot/config.toml

##
# NeoVIM
##
rm ~/.config/nvim/coc-settings.json
rm ~/.config/nvim/init.lua

rm ~/.config/nvim/lua/config/lazy.lua

rm  ~/.config/nvim/lua/plugins/formatters.lua
rm  ~/.config/nvim/lua/plugins/general.lua
rm  ~/.config/nvim/lua/plugins/javascript.lua
rm  ~/.config/nvim/lua/plugins/lsps.lua
rm  ~/.config/nvim/lua/plugins/nav.lua
rm  ~/.config/nvim/lua/plugins/themes.lua
rm  ~/.config/nvim/lua/plugins/webdev.lua

##
# Tmux
##
rm ~/.config/tmux/tmux.conf

##
# Zellij
##
rm ~/.config/zellij/config.kdl

###
# VIM
###
rm ~/.config/vim/.vimrc

##
# Zsh
##
rm ~/.zshenv
rm ~/.config/zsh/.zshrc
rm ~/.config/zsh/.zlogout

##
# Misc
##
rm ~/.config/.Xresources
rm ~/.config/.aliasrc
rm ~/.config/.gitignore_global

################################
# .local files
################################

###
# bin files
###
# Only remove bin files from this repo... accidentally removed
# LazyDocker one time... no bueno.
#
rm ~/.local/bin/7zHere
rm ~/.local/bin/colorlist
rm ~/.local/bin/docker-compose
rm ~/.local/bin/gitDiffWrapper
rm ~/.local/bin/mktouch
rm ~/.local/bin/NESRip
rm ~/.local/bin/randoMouse
rm ~/.local/bin/UpdateTaoQuoteFile.sh
rm ~/.local/bin/nigelkube.sh
rm ~/.local/bin/dudeQuote.sh
rm ~/.local/dudeDeChing.txt
