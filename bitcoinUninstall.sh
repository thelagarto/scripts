#!/bin/bash

# Color

   co1="\e[1;31m" # Rojo claro
   co2="\e[1;33m" # Amarillo claro
   co3="\e[1;32m" # Verde claro
   co4="\e[1;36m" # Cian claro
   co5="\e[1;34m" # Azul claro
   co6="\e[1;35m" # Magenta claro
   co7="\e[1;37m" # Blanco
   co30="\e[38;5;208m\e[1m" # Naranja (formato extendido)
   endC="\e[0m"

   echo -e "\n${co30}Deleting Bitcoin...${endC}\n\n"



function_clean(){
   echo -e "${co5}[+] ${endC}${co4} Terminanting old bitcoin core. Stop...${endC}\n"
   bitcoin-cli stop &> /dev/null

   echo -e "${co1}[!] ${endC}${co6} Do you want to delete this files and directories:${endC}\n"

   file $HOME/.bitcoin
   ls /usr/local/bin/bitcoin*


read -p "¿DELETE? (yes/no): " respuesta

if [[ "$respuesta" == "yes" ]]; then
   echo "Deleting..."
   sudo rm -r -f /usr/local/bin/bitcoin*
   sudo rm -r -f $HOME/.bitcoin/

elif [[ "$respuesta" == "no" ]]; then
    echo "Exit"
else
    echo "Please write yes or no"
fi
}

function_clean
