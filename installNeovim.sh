#!/bin/bash

echo "Install Neovim for Ubuntu\n"

if command -v nvim >/dev/null 2>&1; then
    echo "[+] Neovim already installed"
else
    echo -e "[+] Neovim not installed\n\tInstalling"

fi
    sudo apt install neovim

# verifica que quedo instalado

nvim --version

# La salida muestra:
# NVIM v0.11.x
# Build type: Release
# LuaJIT 2.1.x


# Verifica el archivo
echo -e "\n[+] File weight:\n"
du -sh /usr/bin/nvim     # ~10 MB, sin dependencias gráficas


# instalacion de paquetes completa

echo -e "\n[+] Installing libraries:\n"

sudo apt install tree gcc make ripgrep tree-sitter-cli

# si no instala tree-sitter-cli usa esta instalacion:
#
# # Verifica que tengas Node.js y npm instalados
#
#   node --version
#   npm --version
# # Instala tree-sitter-cli globalmente

#   sudo npm install -g tree-sitter-cli

# Instalamos la fuente nerfont necesaria: JetBrainsMono
echo -e "[+] Installing JetBrainsMono fonts"
mkdir -p ~/.local/share/fonts
ls ~/.local/share/fonts/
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

echo -e "[+] Installing NvChad"
git clone https://github.com/NvChad/starter ~/.config/nvim && nvim

# Borramos los archivos de .git

sudo rm -r ~/.config/nvim/.git

# deberia mostrar el tree completo:

echo -e "[+] Neovim Tree"

tree ~/.config/nvim/


echo "Abre nvim y ejecuta :MasonInstallAll y :TSInstallAll"


# ##   Colocar el plugin para markdon en lua aqui 

# ~/.config/nvim/lua/plugins/markdown.lua
# abre nvim y ejecuta

:Lazy sync
:TSInstall markdown markdown_inline

# salir y volver a entrar

# abre un file.md y ejecuta

:RenderMarkdown enable


