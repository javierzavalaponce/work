import RPi.GPIO as gpio
import time


pin =7

gpio.setmode(gpio.BCM)

gpio.setup(pin, gpio.OUT)

gpio.output(pin,True)
time.sleep(1)

gpio.output(pin,False)


gpio.cleanup()


