```{=latex}
\clearpage
```
## Muestreo y control digital

La idea fundamental es que un control digital no trabaja observando y corrigiendo la planta continuamente. Lo hace mediante una secuencia de mediciones y acciones que se repiten en instantes determinados.

En lugar de trabajar con toda la función continua \(\theta(t)\), obtenemos una secuencia de valores: $\theta[0],\theta[1],\theta[2],\theta[3],\ldots$
Donde:
$$
\theta[k]=\theta(kT_s)
$$

El muestreo es el procedimiento mediante el cual el sistema digital obtiene esas observaciones (discretas).

### Retención (ZOH)

El controlador obtiene una nueva medición , por ejemplo, cada $8 ms$, pero la planta física no deja de evolucionar durante ese intervalo de tiempo.

¿Qué sucede entonces con la señal de control?

Una solución habitual consiste en utilizar un retenedor de orden cero *(ZOH, Zero-Order Hold).*

Su funcionamiento conceptual es sencillo:

1. El controlador calcula una acción de control.

2. El actuador recibe esa acción.

3. La acción permanece constante hasta el siguiente instante de actualización.

4. Se obtiene una nueva medición y se calcula una nueva acción.
Por tanto, aunque la planta evoluciona continuamente, la señal de control cambia por escalones.

**Muestrear**: obtener información de la planta en instantes discretos.

**Retener**: mantener constante la señal de control entre actualizaciones.

\newpage

### El controlador digital: calcular una acción

Por ejemplo, un controlador proporcional:
$$
u[k]=K_p e[k]
$$

Donde:
$$
e[k]=r[k]-y[k]
$$

* $r[k]$: referencia.
* $y[k]$: posición medida.
* $e[k]$: error.
* $K_{p}$ ganancia proporcional.
* $u[k]$: acción de control.*

En control continuo utilizamos funciones del tiempo \(t\) y la transformada de Laplace:

$$
x(t)\longrightarrow X(s)
$$

En control digital trabajamos con secuencias de muestras indexadas por \(k\):
$$
x[k]\longrightarrow X(z)
$$


La transformada Z permite estudiar matemáticamente esas secuencias, de manera análoga a como Laplace permite estudiar señales y sistemas continuos.


Por ejemplo, una ecuación de diferencias: $y[k]=a\,y[k-1]+b\,u[k]$

Describe cómo se calcula la salida actual a partir de la salida anterior y la entrada actual. Aplicando transformada Z, bajo condiciones iniciales nulas: $Y(z)=a z^{-1}Y(z)+bU(z)$

Reordenando:
$$
G(z)=\frac{Y(z)}{U(z)}
=\frac{b}{1-az^{-1}}
$$


Esta es una función de transferencia discreta.


### Discretizar una planta continua

Tomemos:

$$
G(s)=\frac{1}{s+1}
$$

Esta función describe un sistema continuo. Si le aplicamos una entrada, su salida evoluciona continuamente.

Queremos construir un modelo que nos permita calcular la salida mediante muestras cada $T_s$ segundos.

Para ello necesitamos conocer tres elementos:

1. La planta continua $G(s)$

2. El periodo de muestreo $T_s$

3. El comportamiento de la señal de entrada entre muestras. Utilizaremos un retenedor de orden cero **ZOH**.

La idea fundamental: no se convierte mágicamente una función de Laplace en una función $Z$. Primero se determina cómo evoluciona la planta entre dos muestras y se construye una ecuación que describe esa evolución.

Si el controlador entrega una acción $u[0]$ en el instante inicial y tenemos un ZOH, esa acción permanece constante durante todo el intervalo:

$$
0\leq t<T_s
$$

En el siguiente instante, $t=T_s$, el controlador calcula una nueva acción $u[1]$.


¿Cómo calculará la planta su nueva salida $y[1]$, si conocemos su salida anterior $y[0]$ y mantenemos constante la entrada $u[0]$ durante esos (
ejemplo) 8 milisegundos?, es decir $T_s=0.008$

$$
G(s)=\frac{1}{s+1}
$$

1. Primero, interpretemos la función de transferencia

Multiplicando:
$$
(s+1)Y(s)=U(s)
$$

Recordemos que, en Laplace, la multiplicación por $s$ representa la derivada temporal (bajo condiciones iniciales nulas).

Por tanto, en el dominio del tiempo:
$$
\dot y(t)+y(t)=u(t)
$$

Esta es la planta $G$ expresada mediante una ecuación diferencial.

* $u(t)$ es la entrada aplicada.
* $y(t)$ es la salida.
* $\dot y(t)$ representa qué tan rápido cambia la salida.

2. Ahora observemos un solo intervalo de muestreo
En el instante inicial tenemos:

$$
y(0)=y[0]
$$

El controlador entrega:

$$
u(t)=u[0]
$$

Y, debido al retenedor de orden cero, esa entrada permanece constante durante el intervalo:
$$
0\leq t<T_s
$$

Nuestra ecuación diferencial queda:
$$
\dot y(t)+y(t)=u[0]
$$

O equivalentemente:
$$
\dot y(t)=u[0]-y(t)
$$

Aunque la entrada permanece constante, la salida sigue cambiando.
La solución de esta ecuación diferencial, considerando que la entrada es constante, es:
$$
y(t)=u[0]+(y[0]-u[0])e^{-t}
$$

- $y[0]$: valor inicial de la salida.
- $u[0]$: entrada constante durante el intervalo.
- $e^{-t}$: describe cómo evoluciona la diferencia entre ambos valores.




\newpage
## Transformada Z

La Transformada Z es la versión discreta de la Transformada de Laplace. Así como Laplace convierte ecuaciones diferenciales (tiempo continuo) en algebraicas, la Transformada Z convierte ecuaciones en diferencias (tiempo discreto) en algebraicas.

La definición formal es:

$$
X(z)=\sum_{k=0}^{\infty}x[k]z^{-k}
$$

Y la relación con Laplace es:

$$
z=e^{sT}
$$

