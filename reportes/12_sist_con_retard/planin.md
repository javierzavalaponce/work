planeación :

uso de Retardo: Buffer exacto (deque).

RK4: Se implementa como una función genérica que integra cualquier ecuación diferencial.

Desacoplamiento: La planta G y el controlador H se definen como diccionarios (o clases) que contienen su estado actual y su función de derivadas.

Batch: Para simular otra cosa, solo creas un nuevo diccionario con otra función de derivadas y se lo pasas al mismo bucle de simulación.

---
Conclusión de la Planeación. proyecto dividido en tres capas:

Capa de Datos: Listas num/den y el valor de tau.

Capa de Simulación (Tiempo): Conversión a espacio de estados + RK4 + Buffer exacto.

Capa de Análisis (Frecuencia): Evaluación en jωjω + Multiplicación por e−jωτe−jωτ (sin Padé) + Gráfico.

usar scipy.signal.tf2ss(num, den) para que Python haga la conversión de matrices por ti automáticamente.

----

Bitácora de Proyecto: 

Simulador y Analizador de Estabilidad

Objetivo General:
Desarrollar una herramienta modular en Python para el análisis de sistemas de control con retardos exactos. El proyecto se divide en dos fases: análisis en frecuencia (Nyquist) y simulación en el tiempo (RK4). Se prioriza el desacoplamiento de código (programación funcional) y la precisión matemática (evitando aproximaciones como Padé).

Arquitectura (Capa de Datos):
Se implementará un "Catálogo de Sistemas" utilizando diccionarios de Python.

Plantas (G) y Controladores (H): Se definirán mediante listas de coeficientes num (numerador) y den (denominador). Esto facilita la creación de variaciones (ej. cambiar un polo) sin reescribir ecuaciones.

Retardo (Tau): Se definirá como un valor numérico en segundos.

Fase 1: Análisis de Nyquist (Punto de partida)

    Enfoque: Evaluación directa usando polinomios num/den.

    Lógica: Se calculará la respuesta en frecuencia del lazo abierto L(jω)=H(jω)G(jω)L(jω)=H(jω)G(jω). Para incorporar el retardo exacto, se multiplicará el vector resultante por el término fasorial e−jωτe−jωτ (en lugar de usar aproximaciones).

    Herramientas: numpy (para manejo de vectores complejos y cálculo de e−jωτe−jωτ) y matplotlib (para el gráfico).

Fase 2: Simulación en el Tiempo (Futuro)

    Conversión: Se reutilizará la función propia tf2ss(num, den) (validada y aprobada) para convertir las funciones de transferencia a espacio de estados (Matrices A,B,C,DA,B,C,D).

    Integración: Se implementará un motor genérico Runge-Kutta 4 (RK4).

    Manejo del Retardo: Se preservará el uso de un buffer exacto (collections.deque) para almacenar la señal de control u(t)u(t) y alimentar la planta con u(t−τ)u(t−τ). El buffer se leerá antes de escribir en él en cada iteración.

Estado Actual:

--Planeación finalizada y arquitectura definida.

--Siguiente paso: Codificación del script nyquist.py usando la capa de datos y evaluación directa de polinomios.


---

2. ¿Qué te falta en la implementación práctica del PID? 

El PID "de libro" es simple. El PID real (el que usan los PLCs industriales) 
tiene detalles que no están en la ecuación y que son los que causan problemas:

Saturación y Anti-windup: ¿Qué pasa si la planta no puede dar más del 100%? El integrador se "enrolla". (Lo vimos hoy).

Derivative Kick: Si la referencia r da un salto brusco, el derivativo calcula una derivada infinita y da un pico enorme en u. Solución: derivar solo la salida (-Kd·dy/dt), no el error.

Filtro derivativo: El derivativo amplifica el ruido de medición. En la práctica, se le pone un filtro pasa-bajos (Kd·s / (1 + s·Tf)).

Discretización (Tustin vs. Euler): Cómo pasar de la ecuación continua a la implementación digital. (Hoy usamos Euler hacia adelante).

Bumpless transfer: Cómo pasar de manual a automático sin que la señal dé un salto.

Ninguno de estos está en la ecuación del PID, y todos son los que hacen que un PID "funcione" en la vida real.

---

¿Falta u_min/u_max para la saturación futura? 

---

Fase 3: Capa de Configuración (JSON) y Orquestador

Objetivo: Desacoplar los parámetros del código, de modo que 
tanto la simulación temporal como el análisis de Nyquist 
consuman la misma "fuente de verdad" (un archivo JSON).

Contrato JSON (esquema único):
- planta: num, den (cualquier tamaño, tf2ss lo soporta).
- controlador: kp, ki, kd (separados), u_min, u_max (null = sin saturación).
- retardo: tau.
- simulacion: dt, t_final.
- analisis: omega_min, omega_max, puntos.

Decisión de diseño (controlador):
El JSON solo guarda kp, ki, kd. La capa de frecuencia 
construye H_num/H_den a partir de ellos:
  - P:   H_num=[kp],          H_den=[1]
  - PI:  H_num=[kp, ki],      H_den=[1, 0]
  - PID: H_num=[kd, kp, ki],  H_den=[1, 0, 0]
Así se evita duplicación y desincronización entre capas.

Decisión de diseño (saturación):
u_min/u_max se incluyen en el JSON desde el inicio (null = sin límite).
El código de simulación los ignorará hasta la fase de anti-windup,
pero el contrato queda preparado para sistemas reales.

Decisión de diseño (salidas):
El script generará nombres de archivo ad-hoc a partir de los parámetros,
ej: sim_tau0.70_kp2.00.png, nyquist_tau0.70.png.

Arquitectura de archivos (separación de responsabilidades):
- capa_datos.py:      carga y valida el JSON.
- capa_tiempo.py:     simulación RK4 + buffer de retardo.
- capa_frecuencia.py: análisis de Nyquist (evaluación en jω + e^(-jωτ)).
- main.py:            orquestador; lee JSON y llama a las capas.

Fase futura (visualizador):
Una vez sólidas las capas, se envolverán en Flask (o Streamlit)
para un formulario web con los 8 parámetros y visualización de
las gráficas generadas. No se implementa hasta validar las capas.
---

sim4/
├── conversion_tf2ss.py   ← tf2ss (matemática pura)
├── capa_tiempo.py        ← simulación (importa tf2ss)
├── capa_frecuencia.py    ← Nyquist (no necesita tf2ss por ahora)
├── main.py               ← orquestador (futuro)
└── params.json           ← configuración (futuro)


PID: H(s) = kp + ki/s + kd·s = (kd·s² + kp·s + ki)/s → H_num = [kd, kp, ki], H_den = [1, 0, 0]



{
  "planta": {
    "num": [10],
    "den": [1, 2, 5]
  },
  "controlador": {
      "kp": 2.0,
      "ki": 0.5,
      "kd": 0.1,
      "u_min": null,
      "u_max": null
  }
  "retardo": {
    "tau": 0.7
  },
  "simulacion": {
    "dt": 0.01,
    "t_final": 15.0
  },
  "analisis": {
    "omega_min": 0.01,
    "omega_max": 10.0,
    "puntos": 1000
  }
}
