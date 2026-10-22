
#!/usr/bin/env python3
#< ------------------------------------------------------------------------ >|
# Usalo asi: 

# $ python3 portscanner.py
# [>] Enter target host:   10.129.173.15
# [>] Enter starting port: 20
# [>] Enter ending port:   10505


import socket
import threading
import time
#print("\n\t[+] Cargando Modulos...")
#print(socket)
#print(threading)
#print(time)
# print(socket.__file__)


class PortScanner:
    def __init__(self, target_host, start_port, end_port):
        self.open_ports = []
        self.target_host = target_host
        self.start_port = start_port
        self.end_port = end_port

    def is_port_open(self, port):
        try:
            with socket.socket(socket.AF_INET, socket.SOCK_STREAM) as s:
                # AF_INET      - Indicate IPv4 Addres
                # SOCK_STREAM  - TCP socket for streaming data
                s.settimeout(1)
                s.connect((self.target_host, port)) 
                # connect espera una tupla, por eso los parentesis
                # tambien funcionaria asi, pero hay que crear una variable    
                # direccion = (self.target_host,port)
                # s.connect(direccion)
            return True
        except (socket.timeout, ConnectionRefusedError):
            return False

    def scan_ports(self):
        open_ports = [port for port in range(self.start_port, self.end_port + 1) if self.is_port_open(port)]
        return open_ports



def main():
    target_host =  input("\n[>] Enter target host:   ")
    start_port = int(input("[>] Enter starting port: "))
    end_port =   int(input("[>] Enter ending port:   "))

    scanner = PortScanner(target_host, start_port, end_port)

    open_ports = scanner.scan_ports()
    print ("Open ports: ", open_ports)

# llama al main method cuando el file se ejecuta como script
#pero no cuando se utiliza como un module:
if __name__ == "__main__":
    main()
# Cuando se ejecuta la funcion directamente la condicion devuelve True
# Si el script se corre directamente, entonces llama a main()
