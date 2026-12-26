#!/bin/bash

# Colores (combinando negrita y color en una sola secuencia)
    co1="\e[1;31m"
    co2="\e[1;33m"
    co3="\e[1;32m"
    co4="\e[1;36m"
    co5="\e[1;34m"
    co6="\e[1;35m"
    co7="\e[1;37m"
    co30="\e[1;38;5;208m"
    endC="\e[0m"

# Paleta de colores como en AutoCad 
    printf "${co3}[+] Color 1 ${endC} ${co1}   ■ RED ${endC}\n"
    printf "${co3}[+] Color 2 ${endC} ${co2}   ■ YELLOW ${endC}\n"
    printf "${co3}[+] Color 3 ${endC} ${co3}   ■ GREEN ${endC}\n"
    printf "${co3}[+] Color 4 ${endC} ${co4}   ■ CYAN ${endC}\n"
    printf "${co3}[+] Color 5 ${endC} ${co5}   ■ BLUE ${endC}\n"
    printf "${co3}[+] Color 6 ${endC} ${co6}   ■ MAGENTA ${endC}\n"
    printf "${co3}[+] Color 7 ${endC} ${co7}   ■ WHITE ${endC}\n"
    printf "${co3}[+] Color 30 ${endC} ${co30}  ■ ORANGE ₿ ${endC}\n"
