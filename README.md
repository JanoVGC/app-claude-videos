# ClipFlotante

Reproduce videoclips de YouTube **sin sonido** en una **mini ventana flotante** que queda siempre encima mientras trabajas, con **playlists** propias.

Es una sola página web (`index.html`), sin dependencias ni instalación.

## Arrancar

YouTube no reproduce vídeos desde una página abierta como archivo (`file://`), así que hay que servirla en `localhost`:

- **Windows:** doble clic en `iniciar.bat` (necesita Python instalado).
- **macOS / Linux:**

```bash
./iniciar.sh
```

Se abre `http://localhost:8080`. Sin Python, sirve cualquier servidor estático, por ejemplo `npx serve -l 8080`.

## Uso

1. Crea una playlist en la barra lateral (o usa «Mi playlist»).
2. Pega uno o varios enlaces de YouTube (uno por línea) y pulsa **Añadir**. Valen enlaces `watch?v=`, `youtu.be/`, `shorts/`, `embed/`, `live/` o el ID del vídeo.
3. Pulsa **▶ Reproducir** y luego **Mini ventana**: el vídeo pasa a una ventana pequeña siempre visible que puedes mover y redimensionar. Desde ella puedes ir al anterior/siguiente o pausar; al cerrarla, el vídeo vuelve a la página en el mismo punto.

Más funciones: reordenar arrastrando o con ↑ ↓, aleatorio 🔀, repetir 🔁, y saltar automáticamente los vídeos que no se pueden insertar.
Atajos: `k` reproducir/pausa, `n` siguiente, `p` anterior, `m` mini ventana.

Las playlists se guardan en el navegador (localStorage). **Exportar** descarga una copia JSON; **Importar** la añade a las que ya tienes.

## Requisitos y límites

- **Mini ventana:** Chrome o Edge de escritorio 116+ (API *Document Picture-in-Picture*). En Firefox y Safari la app funciona, pero sin la ventana flotante.
- **Anuncios:** se usa el reproductor oficial de YouTube para webs (dominio `youtube-nocookie.com`). Los vídeos insertados suelen tener pocos anuncios o ninguno, pero la app no los bloquea. Para no tener ninguno, inicia sesión en el navegador con una cuenta de YouTube Premium.
- Algunos videoclips no se pueden ver fuera de YouTube porque el autor lo prohíbe; la app los marca y los salta.
