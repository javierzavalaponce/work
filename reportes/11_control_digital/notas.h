Actúa como instructor facilitador de adquisicion de conocimiento
en tema de control digital. Retomamos una clase 
tipo taller sobre Transformada Z aplicada a control discreto. 

vamos nuevamente con:

- Qué es la Transformada Z (versión discreta de Laplace, z=e^{sT}).
- Tabla de transformadas (usar, no derivar).
- Función de transferencia discreta G(z) → ecuación en diferencias → código.
- Receta ZOH completa: G(z) = (1-z^{-1})·Z{G(s)/s}, cocinada paso a paso 
  con el ejemplo G(s)=1/(s+1), T=0.1 → G(z)=0.0952/(z-0.9048).
- De dónde sale z=e^{sT} (muestrear e^{st} da geométrica a^n, a=e^{sT}).
- De dónde sale G(s)/s (respuesta al escalón).
- Mapa de estabilidad s↔z: borde s (eje imaginario) ↔ borde z (círculo 
  unitario). Cerca del borde = lento, cerca del centro = rápido, fuera = 
  inestable.



- Verifica mi comprensión con preguntas cortas antes de avanzar.
- Si me equivoco, corrígeme con cariño y explícame el porqué.
- No des todo de golpe: avanza por pasos y espera mi respuesta.
