hardware:

Elemento	GPIO BCM	Pin físico
Botón	          14	8
GND del botón	   —	6
Display CLK	      23	16
Display DIO	      24	18

--

este es el primer paso para crear el servicio:

sudo vim /etc/systemd/system/btn_service.service

contenido:


[Unit]
Description=Servicio de deteccion del boton GPIO

[Service]
Type=simple
User=root
ExecStart=/usr/bin/python3 /home/toshiro/btn_service.py
Restart=on-failure

[Install]
WantedBy=multi-user.target


# registrar el servicio:
sudo systemctl daemon-reload

# iniciar el servicio:
sudo systemctl start btn_service

# consultar edo del servicio

systemctl status btn_service

# hacerlo permanente
sudo systemctl enable btn_service


----notas que sirvieron dec-2-2026:

toshiro@raspberrypi:~ $ cat /proc/device-tree/model
Raspberry Pi Model B Rev 2toshiro@raspberrypi:~ $ uname -m
armv6l
toshiro@raspberrypi:~ $ python3 --version
Python 3.9.2
toshiro@raspberrypi:~ $ free -h
               total        used        free      shared  buff/cache   available
Mem:           429Mi        50Mi       288Mi       0.0Ki        90Mi       329Mi
Swap:           99Mi          0B        99Mi
toshiro@raspberrypi:~ $ df -h /
Filesystem      Size  Used Avail Use% Mounted on
/dev/root       7.1G  3.9G  2.8G  59% /
tos

conclusion:
lor recursos de la rpi son muy limitados

