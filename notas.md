App de Ollama con CUDA para Mac Intel con una GPU NVIDIA de cualquier serie que sirva su driver (GTX 16 y RTX 20, 30, 40 y 50) y el driver [xnu-nvg](https://github.com/TheFormidable/xnu-nvg). Sin Terminal. Probada solo en una RTX 5050: en las demás series, sin verificar.

1. Descarga `Ollama-xnu-nvg-app.zip`, haz doble clic para descomprimir y arrastra **Ollama** a Aplicaciones.
2. Ábrela. Como no está firmada por Apple, la primera vez macOS la bloquea: ve a Ajustes del Sistema > Privacidad y seguridad y pulsa **Abrir igualmente**.
3. La primera vez pide aceptar las licencias de NVIDIA y permiso para descargar CUDA (varios GB); luego se abre sola. La primera respuesta tarda más: el driver compila los núcleos para tu tarjeta.

Como la app original de Ollama, al abrirla se añade a los ítems de inicio y arranca sola al iniciar sesión; se quita en Ajustes del Sistema > General > Ítems de inicio.

Versión previa. No se actualiza sola.
