# Calidad antes de publicar

> Que el agente diga «ya quedó» no es evidencia. La evidencia es lo que cualquiera puede volver a correr.

Sirve para cualquier cambio que toque a un cliente: el guion de un agente, una regla de precio, una automatización o una pantalla.

## 1 · Reproduce antes de corregir

Guarda la conversación o el caso que falló, sin datos personales. Si no puedes repetir el error, todavía no sabes qué estás corrigiendo.

## 2 · Del error a la regla

| Paso | Pregunta | Qué queda |
|---|---|---|
| Error real | ¿Qué pasó, con quién y qué debió pasar? | El caso, anonimizado |
| Prueba | ¿Cómo se detecta sin que nadie lo lea? | Un caso que **falla** hoy |
| Corrección | ¿Qué es lo mínimo que lo arregla? | El cambio |
| Regla | ¿Qué impide que regrese? | La prueba, dentro de la suite que se corre siempre |

Si la prueba pasa antes de corregir, no está probando el error.

Lo que debe cumplirse siempre (precios, mínimos, permisos, cuándo callarse) va en código o en datos que el código revisa. Una instrucción en el prompt es una petición, no una garantía.

## 3 · Evidencia antes y después

- El mismo caso, corrido antes y después del cambio.
- La suite completa, no sólo la prueba nueva.
- Si interviene un modelo de IA, varias corridas: una sola respuesta buena no demuestra nada.
- Lo que no se probó, escrito como «no verificado».

## 4 · Revisión independiente

Quien construyó no aprueba. Puede revisar otra persona u otra sesión de IA que reciba el objetivo, el cambio y la evidencia, sin la explicación de quien lo hizo. Su trabajo es buscar por dónde se rompe.

## 5 · Lista para publicar

- [ ] El caso original ya no falla y hay una prueba que lo cuida.
- [ ] Pasó la suite completa.
- [ ] Alguien distinto revisó el cambio.
- [ ] No hay credenciales ni datos personales en el cambio.
- [ ] Se sabe cómo volver a la versión anterior, y quién lo haría.
- [ ] El dueño aprobó lo que cambia precio, oferta, promesas o permisos.
- [ ] Después de publicar, se comprobó el recorrido en vivo.

## 6 · Si algo sale mal

Primero se regresa a la versión anterior y después se investiga. El caso se registra con [`sops/incidentes-y-bugs.md`](../sops/incidentes-y-bugs.md) y vuelve al paso 1.
