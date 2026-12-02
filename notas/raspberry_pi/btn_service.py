
import RPi.GPIO as IO
import subprocess
import sys
import signal
import threading

# ---------------------------------
# CONFIGURACION
# ---------------------------------

BUTTON = 14

SCRIPT_IP = "/home/toshiro/print_ip_on_display.py"

detener = threading.Event()


# ---------------------------------
# CALLBACK DEL BOTON
# ---------------------------------

def mostrar_ip(channel):

    print("Boton pulsado. Lanzando programa IP...")

    subprocess.Popen([
        sys.executable,
        SCRIPT_IP
    ])


# ---------------------------------
# CONFIGURACION GPIO
# ---------------------------------

IO.setmode(IO.BCM)

IO.setup(
    BUTTON,
    IO.IN,
    pull_up_down=IO.PUD_UP
)

IO.add_event_detect(
    BUTTON,
    IO.FALLING,
    callback=mostrar_ip,
    bouncetime=300
)


# ---------------------------------
# ESPERA PERMANENTE
# ---------------------------------

signal.signal(
    signal.SIGTERM,
    lambda signum, frame: detener.set()
)

print("Servicio de boton iniciado.")
print("Esperando pulsacion...")

try:
    detener.wait()

finally:
    IO.cleanup()
    print("Servicio detenido.")




