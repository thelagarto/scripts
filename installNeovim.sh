#!/bin/bash
# Instalacion para ubuntu

sudo apt install neovim

# verifica que quedo instalado

nvim --version

# La salida muestra:
# NVIM v0.11.x
# Build type: Release
# LuaJIT 2.1.x


# Verifica el archivo

du -sh /usr/bin/nvim     # ~10 MB, sin dependencias gráficas


# instalacion de paquetes completa

sudo apt install gcc make ripgrep tree-sitter-cli

# si no instala tree-sitter-cli usa esta instalacion:
#
# # Verifica que tengas Node.js y npm instalados
#
#   node --version
#   npm --version
# # Instala tree-sitter-cli globalmente

#   sudo npm install -g tree-sitter-cli

# Instalamos la fuente nerfont necesaria: JetBrainsMono

mkdir -p ~/.local/share/fonts

# Descarga el archivo zip de la última versión

curl -LO https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.zip

# Descomprime e instala:**

unzip JetBrainsMono.zip -d ~/.local/share/fonts/JetBrainsMono

rm  ~/.local/share/fonts/JetBrainsMono.zip

# Actualiza la caché de fuentes:**

fc-cache -f -v


# Limpiamos configuraciones precedentes

rm -rf ~/.config/nvim
rm -rf ~/.local/state/nvim
rm -rf ~/.local/share/nvim


# Instalamos NVChad

git clone https://github.com/NvChad/starter ~/.config/nvim && nvim

# Borramos los archivos de .git

sudo rm -r ~/.config/nvim/.git

# deberia mostrar el tree completo:

tree ~/.config/nvim/



echo "Abre nvim y ejecuta :MasonInstallAll y :TSInstall all"
