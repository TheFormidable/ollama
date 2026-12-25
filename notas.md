App de Ollama v0.40.25 con CUDA. Descarga los dos archivos y ejecuta `instalar-ollama-app.command`. Código: rama `mac-intel-cuda`.

Para Mac Intel (macOS 15, AVX2) con GPU NVIDIA RTX 50 y el driver [xnu-nvg](https://github.com/TheFormidable/xnu-nvg), experimental. **Versión previa**, probada solo en una RTX 5050 de 8 GB. No lleva bibliotecas de NVIDIA ni modelos: el instalador descarga las bibliotecas de NVIDIA.

**Probado:** su motor desde la línea de órdenes genera texto (Qwen3.5-9B, unas 55 t/s).

**No verificado:** **la app de escritorio**: arrancando su servidor y el instalador.
