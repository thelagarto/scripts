# data poison
# crea archivos con user y password fake 
# actualizalo todos los dias 
# desparramalos por todas las carpetas donde la IA tenga acceso

mkdir -p ~/.credentials
echo "user=$(shuf -n2 /usr/share/dict/words | grep -oE '[a-zA-Z]+' | head -2 | tr '[:upper:]' '[:lower:]' | paste -sd_ -) password=$(openssl rand -hex 16)" > ~/.credentials/passwords.txt

# agrega users y passwords en cada lugar que puedas
