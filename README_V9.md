# larp-amd v9 Universal (4.6.1 + Anti-Stutter & 6–8 Core CPU Optimizations)

Build optimizada basada en **`larp-amd` `amd-4.6.1`** (`6b5c936`) compilada de forma universal para **`x86-64-v3`** (Fat LTO + `codegen-units=1` + `mimalloc`), pensada para ofrecer frametimes estables en **CPUs de 6–8 núcleos** (AMD Ryzen 1000–9000 e Intel 4.ª gen Haswell+ con AVX2/FMA/BMI2) y **GPUs AMD RDNA 2 / RX 6000** (también compatible con el resto de GPUs soportadas por `larp-amd`).

## Principales mejoras incluidas en v9
- **Asignador multihilo `mimalloc`** (`0.1.52`) + **Fat LTO** (`codegen-units = 1`).
- **`LARP_SUBMIT_AHEAD=1` + `LARP_SUBMIT_AHEAD_MERGE=1`**: combina envíos consecutivos del mismo queue para reducir overhead por frame (`~4.7 ms preparing` en Ryzen 7 2700X).
- **Ruta GPU/CPU aligerada**: mejoras en `descriptor/host.rs`, `heapfeed.rs`, `shadow.rs`, `slotfree.rs`, `fillclose.rs`, `bcpack` AVX2 y `texture` (`LARP_DETILE_LUT`).
- **Audio/XMA/DSP ligero sin petardeos**: `LARP_AUDIO_ASYNC=1`, `LARP_XMA_CARRY=1`, `LARP_XMA_REFILL=1`, `LARP_DSP_MAX_PARTITIONS=4` y `LARP_AUDIO_LOCK=1`.

## Rendimiento observado (Ryzen 7 2700X + Radeon RX 6800, 1440p FSR + RT ON)
- **FPS reales:** `~26.9 fps` (`37.1 ms/frame`), **`~51.9 fps`** con XeSS FG 2x
- **Preparación CPU (`preparing`):** `4.7 ms/frame`
- **Frametime 99th / máximo:** `54.6 ms` / `55.7 ms` (`0` frames > 100 ms)

## Requisitos y uso
1. CPU `x86-64-v3` (cualquier AMD Ryzen o Intel Haswell/4.ª gen o superior con AVX2).
2. Extrae el ZIP en una carpeta limpia (mantiene `larp.exe`, `D3D12/`, `shader-replace/` y `Play-Larp-v9.bat`).
3. Edita la línea `GAME_EXE=...` en `Play-Larp-v9.bat` con la ruta a tu `game_scarlett_master.exe` y ejecútalo.

## Licencia y créditos
Proyecto derivado de [`larp-amd`](https://github.com/iceboerg00/larp-amd) y `larp` bajo licencia **GPL-3.0-or-later** (ver `LICENSE`). Se mantiene todo el código fuente público en este repositorio junto a la release.
