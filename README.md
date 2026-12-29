# Community AZXION Framework OS

Framework abierto para que una persona o equipo modele su operación comercial y conecte herramientas de IA con contexto, datos, métricas y procesos verificables.

## Empieza aquí

- [`EMPIEZA-AQUI.md`](EMPIEZA-AQUI.md): ruta paso a paso para adaptar el sistema a tu negocio.
- [`AGENTS.md`](AGENTS.md): instrucciones comunes que deben cargar las herramientas de IA.
- [`IMPLEMENTA-SISTEMA-COMERCIAL.md`](IMPLEMENTA-SISTEMA-COMERCIAL.md): cómo conectar marketing, prospección, seguimiento, ventas, entrega, producto e inteligencia de negocio.
- [`guia-operacion.md`](guia-operacion.md): operación diaria y ciclo de mejora.

## Arquitectura

```text
CONTEXTO + DATA → INTELIGENCIA → OPERACIÓN → RESULTADO → APRENDIZAJE
```

El repositorio incluye onboarding, modelo comercial, contratos de métricas e integraciones, plantillas para agentes, procedimientos, esquema de datos y un validador. Adapta el núcleo a la operación real de cada negocio; el framework no presupone una industria.

## Rutinas comerciales

Skills para un negocio que vende por conversaciones. Leen todo lo propio del negocio de `client.config.yaml` y ninguna envía mensajes: preparan, y una persona decide.

| Skill | Qué resuelve |
|---|---|
| [`laboratorio-conversacional-diario`](skills/laboratorio-conversacional-diario/SKILL.md) | Lee las conversaciones del día y entrega el reporte |
| [`curacion-de-datos`](skills/curacion-de-datos/SKILL.md) | Comprueba que los datos estén completos antes de concluir algo |
| [`arquitecto-comercial`](skills/arquitecto-comercial/SKILL.md) | Encuentra dónde se pierden las ventas y propone un solo cambio |
| [`arte-del-seguimiento`](skills/arte-del-seguimiento/SKILL.md) | Dice a quién darle seguimiento hoy y redacta con contexto real |
| [`voz-del-negocio`](skills/voz-del-negocio/SKILL.md) | Mide cómo escribe el negocio y revisa que los mensajes suenen así |
| [`inteligencia-de-negocio`](skills/inteligencia-de-negocio/SKILL.md) | Convierte lo registrado en tableros |
| [`vigia`](skills/vigia/SKILL.md) | Avisa si una rutina dejó de correr o algo está por vencer |

Para activarlas, sigue [`INSTALAR.md`](skills/laboratorio-conversacional-diario/INSTALAR.md). Los ejemplos usan Zernio para las conversaciones y Supabase para los datos; con otras herramientas, adapta el [mapeo](skills/laboratorio-conversacional-diario/references/mapeo-zernio-supabase.md). Todas las que corren solas cumplen el [contrato de rutinas](skills/CONTRATO-DE-RUTINAS.md).

Antes de publicar un cambio, usa [`docs/calidad-antes-de-publicar.md`](docs/calidad-antes-de-publicar.md).

## Principios de instalación

1. Instala una copia independiente por negocio y mantén privados sus datos.
2. Documenta primero el proceso real y sus excepciones.
3. Empieza con un recorrido y una restricción prioritaria.
4. Declara fuentes, cobertura, permisos, aprobaciones y rollback.
5. Valida el recorrido antes de producción y amplía la autonomía de la IA con evidencia.

Las métricas declaran fuente, fórmula, cobertura y límites. Si la evidencia es insuficiente, se marca `no medible`. Nunca guardes credenciales ni datos personales en el repositorio.

Consulta [`docs/validation-and-release.md`](docs/validation-and-release.md) antes de activar una instancia. Este repositorio incluye una licencia CC BY 4.0 en [`LICENSE`](LICENSE): acredita la fuente, enlaza la licencia e indica los cambios realizados.
