# Planificador de Adiestramiento Positivo · ARA 4160

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara4160/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4160/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Planificador de Adiestramiento Positivo logo">

**Planificador local de adiestramiento positivo con rutina, tareas, plazos y recordatorios en el dispositivo.** Crystal, local-first, trilingual (EN/PT/ES).

## Qué hace

Planificador local de adiestramiento positivo con rutina, tareas, plazos y recordatorios en el dispositivo. La demo es sin conexión y determinista: misma entrada, misma salida, siempre.

- Un plan con plazo se vuelve un número semanal: lo que falta dividido por las semanas restantes. Ajusta el ritmo, no a la mascota.
- Solo con recompensas: sin castigo, miedo ni dolor. Un cambio brusco de conducta puede ser dolor o enfermedad; habla con tu veterinario antes de entrenar sobre eso.
- El progreso es información, no presión: una semana más lenta es un dato para el plan, nunca una falla de cuidado.
- Todo queda en este dispositivo: exporta una copia JSON local bajo tu control; nada sobre tu mascota o ti se envía a ningún lugar.

![Captura de la interfaz](assets/print.png)

## Cómo ejecutarlo

Necesitas [Crystal](https://crystal-lang.org/install/) 1.10+ (sin shards, solo stdlib).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Luego abre <http://127.0.0.1:41600> — inglés por defecto, PT/ES en el selector (preferencia guardada).

## Ejemplo real (demo determinista)

Entradas (ver `exemplo/entrada.json`):

- **Sesiones de adiestramiento positivo planificados** = `20.0`
- **Ya hecho** = `5.0`
- **Hecho por semana** = `3.0`
- **Semanas del plan** = `6.0`

Salidas:

- **Falta hacer**: `15.0`
- **Necesario por semana**: `2.5`
- **Proyección al plazo**: `20.0`
- **Progreso hasta aquí (%)**: `25.0`

```console
$ ./bin/ara4160 demo
Positive Training Planner
{"agent": "ara4160", "name": "Positive Training Planner", "inputs": [20.0, 5.0, 3.0, 6.0], "result": [15.0, 2.5, 20.0, 25.0]}
$ ./bin/ara4160 calculate 20.0 5.0 3.0 6.0 1
```

![Figura principal por ritmo](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Trilingual web UI |
| `GET /api/health` | `{"ok":true,"agent":"ara4160","port":41600}` |
| `GET /api/demo` | Deterministic demo as JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Arquitectura

Programa Crystal único: núcleo de cálculo puro, CLI y `HTTP::Server` de la stdlib ligado solo a `127.0.0.1`. La página trilingüe (inglés por defecto, PT, ES, preferencia guardada en `localStorage`) va integrada en el binario; la misma fórmula corre en el navegador, la CLI y `POST /api/calculate`, y las pruebas fijan los tres a los mismos números.

## Privacidad

Local y privado: sin cuenta, sin nube, sin telemetría, sin peticiones externas. Los datos de tu mascota y tuyos nunca salen de esta máquina; exportar e importar son archivos JSON locales bajo tu control.

## Límites honestos

Herramienta educativa y local: no sustituye al veterinario y no da diagnóstico ni tratamiento. Las decisiones de salud son con tu veterinario; en una emergencia, busca atención veterinaria de inmediato. Solo con recompensas: sin castigo, miedo ni dolor. Un cambio brusco de conducta puede ser dolor o enfermedad; habla con tu veterinario antes de entrenar sobre eso.

## Pruebas

`make check` ejecuta `crystal tool format --check`, `crystal spec` (cálculo central con caso verificado a mano, factor de ritmo, validación, límites educativos en los tres idiomas, export/import local, página trilingüe, ejemplo de accesibilidad - enlace de salto, foco visible, aria-live, movimiento reducido, texto alternativo - READMEs enlazados, gráfico determinista), la demo, un diff del gráfico y una compilación limpia.

## Licencia

MIT © 2026 allyxzs. Parte de la familia ARA (41xx · Mascotas, Animales Domésticos y Cuidado Animal).
