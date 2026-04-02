from flask import Flask
import socket
import os

app = Flask(__name__)

@app.route('/')
def index():
    hostname = socket.gethostname()
    try:
        ip_address = socket.gethostbyname(hostname)
    except:
        ip_address = "Nie udało się pobrać IP"
    
    version = os.getenv("APP_VERSION", "brak_wersji")
    
    return f"IP: {ip_address}<br>Hostname: {hostname}<br>Wersja: {version}"

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=8080)
