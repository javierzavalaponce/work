```{=latex}
\clearpage
```

## Transformada Z


La transformada Z convierte una secuencia temporal en una expresión algebraica.

Su definición bilateral es:
$$
X(z)=\sum_{k=-\infty}^{\infty}x[k]z^{-k}
$$



| Dominio temporal  | Dominio Z |
|:---------|:------------|
| x[k] | X(z)    | 
| x[k-1] | z^{-1}X(z)|  
| x[k-2] | z^{-2}X(z)   |

: la variable z es compleja

permite convertir ecuaciones en diferencias en ecuaciones algebraicas, facilitando el análisis de sistemas discretos. El índice $k$ no es el tiempo físico, el tiempo sería $t=kT_s$ con $T_s$ como el tiempo de muestreo.

### Ecuaciones en diferencias


Consideremos esta sucesión:

$$
x[k]=\{1,2,3,4,5,\ldots\}
$$

Podemos describirla de dos maneras.

1. mediante una fórmula directa
$$
x[k]=k+1
$$

1. mediante su valor anterior
$$
x[k]=x[k-1]+1
$$


Una ecuación como $y[k]=0.5y[k-1]+u[k]$
se denomina:

| Elemento   | Significado |
|:---------|:------------|
| y[k] | Salida actual   | 
| y[k-1] | Salida anterior|  
| u[k] | Entrada actual  |
| 0.5| Factor que pondera la salida anterior  |

: ecuación en diferencias

### la variable $z$

$z$ es una variable compleja que nos permite representar y estudiar el comportamiento de señales y sistemas discretos.

Tomemos una sucesión:
$$
x[k]=1,\ 2,\ 3,\ 4,\ 5,\ldots
$$

podemos construir una serie multiplicando cada elemento por una potencia de algún número $a$:

$$
X(a)=x[0]+x[1]a^{-1}+x[2]a^{-2}+\cdots
$$

Para nuestra sucesión:
$$
X(a)=1+2a^{-1}+3a^{-2}+4a^{-3}+\cdots
$$

Convertimos una lista de números en una expresión que depende 
de una variable. La idea central: podemos evaluar esa expresión para distintos valores de $a$.

En la transformada Z, simplemente llamamos $z$ a esa variable:
$$
\boxed{
X(z)=\sum_{k=0}^{\infty}x[k]z^{-k}
}
$$

tomemos por ejemplo una secuencia de solamente tres elementos:
$$
x[0]=1,\quad x[1]=2,\quad x[2]=3
$$

Su expresión será:
$$
X(z)=1+2z^{-1}+3z^{-2}
$$

Ahora vamos a darle diferentes valores a $z$

| z   | X(z) |
|:---------|:------------|
| 1 | X(1)=1+2(1)+3(1)=6  | 
| 2 | X(2)=1+2(1/2)+3(1/4)=2.75|  
| 0.5 | X(0.5)=1+2(2)+3(4)=17  |

: El valor de z modifica el peso matemático que recibe cada elemento de la sucesión.

$z$ puede ser una variable compleja  $z=a+jb$ o en forma polar: $z=re^{j\theta}$  con $\theta = \omega T_s$



\newpage



| Laplace | Transformada Z |
|---|---|
| $s=\sigma+j\omega$ | $z=re^{j\theta}$ con $\theta = \omega T_s$|
| Sistemas continuos | Sistemas discretos |
| $e^{-sT}$ representa un retardo temporal T | $z^{-1}$ representa un retardo de una muestra |

: Una analogia

Hay una relación matemática muy importante:
$$
\boxed{z=e^{sT_s}}
$$

**Ejercicio**

Para $y[k]=3y[k-1]+2y[k-2]+u[k]$ ¿Cuál sería su representación en el dominio $Z$?
$$
Y(z)=3z^{-1}Y(z)+2z^{-2}Y(z)+U(z)
$$

\newpage 

### Región de Convergencia


La definición de la transformada Z es una suma infinita:
$$
X(z)=\sum_{k=0}^{\infty}x[k]z^{-k}
$$
Una suma infinita no siempre da un número finito: depende del valor de $z$. 
El conjunto de valores de $z$ para los cuales la suma converge se llama 
\textbf{región de convergencia} (ROC). Sin especificar la ROC, la expresión 
algebraica de $X(z)$ está incompleta.

#### Ejemplo: secuencia causal

Tomemos la secuencia más simple que no es finita:
$$
x[k]=a^k \quad\text{para } k\ge 0,
$$
es decir,
$$
x[k]=\{1,\ a,\ a^2,\ a^3,\ \dots\}.
$$
Su transformada Z (unilateral, desde $k=0$) es:
$$
X(z)=\sum_{k=0}^{\infty}a^k z^{-k}
    =\sum_{k=0}^{\infty}\left(\frac{a}{z}\right)^{k}.
$$
Esta es una serie geométrica de razón $q=a/z$. Recordemos el criterio 
de convergencia de la serie geométrica:
$$
\sum_{k=0}^{\infty}q^k=\frac{1}{1-q}
\quad\textbf{solo si } |q|<1.
$$
Si $|q|\ge 1$, la serie diverge (no da un número finito).

#### Aplicando la condición de convergencia

Aquí $q=a/z$. La condición $|q|<1$ significa:
$$
\left|\frac{a}{z}\right|<1
\;\Longleftrightarrow\;
|a|<|z|
\;\Longleftrightarrow\;
|z|>|a|.
$$
Entonces, \textbf{solo para} $|z|>|a|$ podemos escribir:
$$
X(z)=\frac{1}{1-a/z}=\frac{z}{z-a}.
$$
Y la ROC es:
$$
\boxed{\text{ROC}:\ |z|>|a|}
$$


### ROC del filtro RC causal

El filtro RC físico es \textbf{causal}: la salida de ahora depende de la
salida anterior y de la entrada actual, nunca del futuro. Por la regla
de la tabla de ROC, un sistema causal tiene ROC de la forma $|z|>r$.
El polo está en $z=\alpha=\frac{RC}{RC+1}$, así que
$$
\text{ROC}:\ |z|>|\alpha|.
$$
La razón de fondo es que, al ser causal, la respuesta impulsional vive en
$k\ge 0$, la serie geométrica de $\sum h[k]z^{-k}$ tiene la $z$ en el
denominador (razón $\alpha/z$), y converge solo si $|\alpha/z|<1$, es
decir, $|z|>|\alpha|$.



### Tabla resumen de ROC

| Tipo de secuencia | Vive en | Razón de la geométrica | ROC | Ejemplo |
|:------------------|:--------|:-----------------------|:----|:--------|
| **Causal** | $k\ge 0$ | $a/z$ ($z$ en el denominador) | $\lvert z\rvert>\lvert a\rvert$ | $a^k u[k]$ |
| **Anticausal** | $k\le -1$ | $z/a$ ($z$ en el numerador) | $\lvert z\rvert<\lvert a\rvert$ | $-a^k u[-k-1]$ |
| **Bilateral** | $-\infty<k<\infty$ | ambas | $\lvert a\rvert<\lvert z\rvert<\lvert b\rvert$ (anillo) | $a^{k}u[k]+b^{k}u[-k-1]$ |
| **Finita** | intervalo finito | — | todo el plano salvo $0$ y/o $\infty$ | $\{1,2,3\}$ |

: Región de convergencia según el tipo de secuencia






### Respuesta impulsional

La respuesta impulsional $h[k]$ es la salida del filtro cuando la entrada es un impulso $\delta[k]$ (un $1$ en $k=0$, ceros después), partiendo del reposo. 
Para el filtro exponencial, $h[k]=(1−\alpha) \alpha^k u[k]$. El polo de 
$H(z)$ es $z=\alpha$, que es la base de esa exponencial: 
si $∣\alpha∣<1$ la respuesta decae (estable), 
si $∣\alpha∣>1$ explota (inestable).


\newpage

### Tabla de transformadas Z

#### 1. Definición

La transformada Z bilateral de una señal discreta $x[k]$ se define como:

$$
X(z)=\mathcal{Z}\{x[k]\}
=\sum_{k=-\infty}^{\infty}x[k]z^{-k}
$$

La transformada Z unilateral se define como:

$$
X(z)=\mathcal{Z}_u\{x[k]\}
=\sum_{k=0}^{\infty}x[k]z^{-k}
$$

En esta tabla se utiliza principalmente la transformada Z unilateral para señales causales.

#### 2. Transformadas fundamentales

| Señal discreta $x[k]$ | Transformada $X(z)$ | Región de convergencia (ROC) |
|:---|:---|:---|
| $\delta[k]$ | $1$ | Todo $z$ |
| $\delta[k-n]$ | $z^{-n}$ | $z\neq 0$ |
| $u[k]$ | $\dfrac{z}{z-1}$ | $|z|>1$ |
| $a^k u[k]$ | $\dfrac{z}{z-a}$ | $|z|>|a|$ |
| $k u[k]$ | $\dfrac{z}{(z-1)^2}$ | $|z|>1$ |
| $k a^k u[k]$ | $\dfrac{az}{(z-a)^2}$ | $|z|>|a|$ |
| $k^2u[k]$ | $\dfrac{z(z+1)}{(z-1)^3}$ | $|z|>1$ |
| $a^k\cos(\omega k)u[k]$ | $\dfrac{z(z-a\cos\omega)}{z^2-2az\cos\omega+a^2}$ | $|z|>|a|$ |
| $a^k\sin(\omega k)u[k]$ | $\dfrac{az\sin\omega}{z^2-2az\cos\omega+a^2}$ | $|z|>|a|$ |
| $r^k\sin(\omega k)u[k]$ | $\dfrac{rz\sin\omega}{z^2-2rz\cos\omega+r^2}$ | $|z|>|r|$ |

Donde:

- $\delta[k]$: impulso unitario discreto.
- $u[k]$: escalón unitario discreto.
- $k$: índice de tiempo discreto.
- $a,r$: constantes.
- $\omega$: frecuencia angular en radianes por muestra.

#### 3. Propiedades de la transformada Z

| Propiedad | Dominio discreto | Dominio Z |
|:---|:---|:---|
| Linealidad | $ax[k]+by[k]$ | $aX(z)+bY(z)$ |
| Desplazamiento hacia la derecha | $x[k-n]$ | $z^{-n}X(z)$ |
| Desplazamiento hacia la izquierda | $x[k+n]$ | $z^n\left[X(z)-\displaystyle\sum_{m=0}^{n-1}x[m]z^{-m}\right]$ |
| Multiplicación por $a^k$ | $a^kx[k]$ | $X(z/a)$ |
| Multiplicación por $k$ | $kx[k]$ | $-z\dfrac{dX(z)}{dz}$ |
| Primera diferencia | $x[k]-x[k-1]$ | $(1-z^{-1})X(z)$ |
| Acumulación | $\displaystyle\sum_{m=0}^{k}x[m]$ | $\dfrac{X(z)}{1-z^{-1}}$ |
| Convolución | $x[k]*y[k]$ | $X(z)Y(z)$ |

**Nota:** Las expresiones de desplazamiento y diferencia corresponden a la transformada unilateral y consideran condiciones iniciales nulas cuando así se requiere. Para la transformada bilateral, las propiedades de desplazamiento tienen una forma más directa.

#### 4. Transformadas de diferencias finitas

Estas expresiones son importantes para obtener ecuaciones en diferencias y funciones de transferencia digitales.

| Expresión | Transformada Z unilateral |
|:---|:---|
| $x[k-1]$ | $z^{-1}X(z)+x[-1]$ |
| $x[k-2]$ | $z^{-2}X(z)+z^{-1}x[-1]+x[-2]$ |
| $x[k]-x[k-1]$ | $(1-z^{-1})X(z)-x[-1]$ |
| $x[k]-2x[k-1]+x[k-2]$ | $(1-z^{-1})^2X(z)-x[-1]+z^{-1}x[-1]-z^{-1}x[-2]$ |

#### 5. Entradas típicas en sistemas de control digital

| Entrada | Señal discreta | Transformada Z |
|:---|:---|:---|
| Impulso unitario | $\delta[k]$ | $1$ |
| Escalón unitario | $u[k]$ | $\dfrac{z}{z-1}$ |
| Rampa unitaria | $ku[k]$ | $\dfrac{z}{(z-1)^2}$ |
| Parábola unitaria | $\dfrac{k(k-1)}{2}u[k]$ | $\dfrac{z}{(z-1)^3}$ |
| Exponencial | $a^ku[k]$ | $\dfrac{z}{z-a}$ |
| Sinusoidal | $\sin(\omega k)u[k]$ | $\dfrac{z\sin\omega}{z^2-2z\cos\omega+1}$ |
| Cosenoidal | $\cos(\omega k)u[k]$ | $\dfrac{z(z-\cos\omega)}{z^2-2z\cos\omega+1}$ |

#### 6. Correspondencia entre ecuaciones en diferencias y transformada Z

Considérese un sistema discreto:

$$
y[k]+a_1y[k-1]+a_2y[k-2]
=b_0u[k]+b_1u[k-1]
$$

Con condiciones iniciales nulas, aplicando transformada Z:

$$
Y(z)(1+a_1z^{-1}+a_2z^{-2})
=
U(z)(b_0+b_1z^{-1})
$$

La función de transferencia resulta:

$$
G(z)=\frac{Y(z)}{U(z)}
=
\frac{b_0+b_1z^{-1}}
{1+a_1z^{-1}+a_2z^{-2}}
$$

#### 7. Relación entre el plano S y el plano Z

Para un sistema muestreado con periodo $T_s$:

$$
z=e^{sT_s}
$$

Si:

$$
s=\sigma+j\omega
$$

Entonces:

$$
z=e^{\sigma T_s}e^{j\omega T_s}
$$

El módulo de $z$ es:

$$
|z|=e^{\sigma T_s}
$$

Por tanto:

- Semiplano izquierdo del plano S: interior del círculo unitario.
- Eje imaginario del plano S: circunferencia unitaria.
- Semiplano derecho del plano S: exterior del círculo unitario.

Para un sistema discreto causal y estable, todos los polos deben encontrarse estrictamente dentro del círculo unitario:

$$
|z_i|<1
$$

#### 8. Relación con la frecuencia digital

Sobre la circunferencia unitaria:

$$
z=e^{j\Omega}
$$

Donde $\Omega$ es la frecuencia angular digital, expresada en radianes por muestra.

La relación con la frecuencia angular continua es:

$$
\Omega=\omega T_s
$$

Y con la frecuencia en hertz:

$$
\Omega=2\pi fT_s
$$

#### 9. Convención y observaciones

- $k$: índice de tiempo discreto.
- $T_s$: periodo de muestreo.
- $f_s=1/T_s$: frecuencia de muestreo.
- $z$: variable compleja de la transformada Z.
- $X(z)$: transformada Z de $x[k]$.
- ROC: región de convergencia.

**Importante:** La transformada Z no queda completamente determinada por su expresión algebraica si no se especifica la región de convergencia. Esta región permite distinguir señales causales, anticausales y bilaterales.

