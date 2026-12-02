arduino-cli compile   --fqbn arduino:avr:uno   --output-dir ./build   ./fur02_encoder_state_mach.c.ino



el comando de arriba genera el folder build con hex adentro
el comando de abajo pasa a la rpi el hex:
scp build/fur02_encoder_state_mach.c.ino.hex toshiro@172.19.36.83:~
