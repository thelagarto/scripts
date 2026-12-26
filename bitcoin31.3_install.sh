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


#    # Paleta de colores
#    echo -e "${co3}[+] Color 1 ${endC} ${co1}   ■ RED ${endC}"
#    echo -e "${co3}[+] Color 2 ${endC} ${co2}   ■ YELLOW ${endC}"
#    echo -e "${co3}[+] Color 3 ${endC} ${co3}   ■ GREEN ${endC}"
#    echo -e "${co3}[+] Color 4 ${endC} ${co4}   ■ CYAN ${endC}"
#    echo -e "${co3}[+] Color 5 ${endC} ${co5}   ■ BLUE ${endC}"
#    echo -e "${co3}[+] Color 6 ${endC} ${co6}   ■ MAGENTA ${endC}"
#    echo -e "${co3}[+] Color 7 ${endC} ${co7}   ■ WHITE ${endC}"
#    echo -e "${co3}[+] Color 30 ${endC} ${co30}  ■ ORANGE ₿ ${endC}"


COREVERSION="31.3"


   echo -e "\n${co30}Installing Bitcoin Core $COREVERSION ...${endC}\n\n"
   echo



function_clean(){
   #initial clean
   echo
   echo -e "${co5}[+] ${endC}${co4} Terminanting old bitcoin core. Stop...${endC}\n"
   sudo bitcoin-cli stop &> /dev/null
   sleep 3
   echo -e "${co5}[+] ${endC}${co4} Deleting Bitcoin bin files...${endC}\n"
   ls /usr/local/bin/bitcoin*
   sleep 3
   sudo rm -r -f /usr/local/bin/bitcoin*.*
   echo -e "${co5}[+] ${endC}${co4} Deleting Bitcoin data files...${endC}\n"
   file $HOME/.bitcoin
   sleep 3 
   sudo rm -r -f $HOME/.bitcoin/
}

function_tools(){
   #install tools
   echo
   echo -e "${co5}[+] ${endC}${co4}Install tools & libs ${endC}\n"
   sudo apt-get install -y bc jq autoconf file gcc libc-dev make g++ pkgconf re2c git libtool automake gcc xxd figlet
   sleep 1
}

function_dowload_btc(){
   #download bitcoin files
   echo
   #figlet "Bitcoin Core $COREVERSION"
   echo -e "\e[1;38;5;208m$(figlet "Bitcoin Core $COREVERSION")\e[0m"
   echo
   echo -e "${co5}[+] ${endC}${co4}Download Bitcoin $COREVERSION ${endC}\n"
   wget https://bitcoincore.org/bin/bitcoin-core-$COREVERSION/bitcoin-$COREVERSION-x86_64-linux-gnu.tar.gz > /dev/null
   echo -e "${co5}[+] ${endC}${co4}Download checksum SHA256SUMS ${endC}\n"
   wget https://bitcoincore.org/bin/bitcoin-core-$COREVERSION/SHA256SUMS > /dev/null
   echo -e "${co5}[+] ${endC}${co4}Download signatures checksum ${endC}\n"
   wget https://bitcoincore.org/bin/bitcoin-core-$COREVERSION/SHA256SUMS.asc > /dev/null 
   echo -e "${co5}[+] ${endC}${co4}Download signature list ${endC}\n"
   git clone https://github.com/bitcoin-core/guix.sigs > /dev/null 
   sleep 1
}

function_signatures(){
   #verificare firme
   echo
   echo -e "${co5}[+] ${endC}${co4}Verify check SHA256SUMS ${endC}\n"
   shasum --ignore-missing --check SHA256SUMS
   echo -e "${co5}[+] ${endC}${co4}Import signatures to gpg ${endC}\n"
   gpg --import guix.sigs/builder-keys/*
   echo -e "${co5}[+] ${endC}${co4}Verify signatures with gpg  ${endC}\n"
   gpg --verify SHA256SUMS.asc
   echo -e "\n${co6}[!] ${endC}${co1}devs signature visual check required! ${endC}\n\n"
   echo -e "\n${co5}[+] ${endC}${co4}Checking downloaded file: ${endC}${co30}bitcoin-$COREVERSION-x86_64-linux-gnu.tar.gz ${endC}\n"
   sha256sum --check SHA256SUMS --ignore-missing
   sleep 4
}

function_unzip_clean(){
   #unzip bitcoin core
   echo
   echo -e "\n${co5}[+] ${endC}${co4}Unzip Bitcoin Core $COREVERSION${endC}\n"
   tar xzf bitcoin-$COREVERSION-x86_64-linux-gnu.tar.gz -v
   sleep 1
   #pulire files
   echo -e "${co5}[+] ${endC}${co4}Deleting temp files  ${endC}\n"
   #rm -r -f SHA256SUMS  SHA256SUMS.asc  bitcoin-$COREVERSION-x86_64-linux-gnu.tar.gz  guix.sigs
   echo
   sleep 1 
}

function_install(){
  #install files
  echo -e "${co5}[+] ${endC}${co2}Install Bitcoin Core $COREVERSION ${endC}\n"
  sudo install -m 0755 -o root -g root -t /usr/local/bin/ bitcoin-$COREVERSION/bin/*

  echo -e "${co5}[+] ${endC}${co2}Deleting Installation files ${endC}\n"
  file bitcoin-$COREVERSION-x86_64-linux-gnu.tar.gz SHA256SUMS SHA256SUMS.asc guix.sigs 
  sleep 3
  rm -r -f bitcoin-$COREVERSION-x86_64-linux-gnu.tar.gz SHA256SUMS SHA256SUMS.asc guix.sigs bitcoin-$COREVERSION 

  sleep 2
}

function_conf(){
  #create bitcoin.nconf
  printf "${co5}[+] ${endC}${co2}Creating bitcoin.conf ${endC}\n"
  mkdir -p $HOME/.bitcoin
  echo
  echo -e "regtest=1\nfallbackfee=0.0001\nserver=1\ntxindex=1" > $HOME/.bitcoin/bitcoin.conf
# echo $(cat $HOME/.bitcoin/bitcoin.conf)
  sleep 1
  echo -e "${co5}[!] ${endC}${co1}$(bitcoind --version | grep version ) ${endC}"
  echo -e "${co5}[+] ${endC}${co2}bitcoin.conf file content:${endC}"
  cat $HOME/.bitcoin/bitcoin.conf 
}

function_clean
function_tools
function_dowload_btc
function_signatures
function_unzip_clean
function_install
function_conf
