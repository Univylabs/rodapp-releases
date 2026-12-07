# rodapp-releases

Releases de RodaApp para descarga directa (fuera de Google Play, mientras
la app está en beta privada).

Descargá el APK más reciente desde la sección [Releases](../../releases)
de este repo.

## Página de descarga (`/descargar`)

`descargar.html` se publica como https://univylabs.github.io/rodapp-releases/descargar
(GitHub Pages sirve `x.html` también como `/x`). Es el link para la bio de
Instagram, QR, etc.: detecta el teléfono y muestra un solo botón; el salto a
la tienda pasa solo cuando la persona lo toca (nunca hay redirección automática).

**Campañas (`?o=`)**: `descargar?o=ig_bio`, `descargar?o=qr_bici`... Formato
válido `^[a-z0-9_-]{1,30}$`; si no valida se usa `directo`.
- Google Play (Install Referrer): `utm_source=<o>&utm_medium=descargar&utm_campaign=<o>`.
- App Store: `ct=<o>&mt=8`. El `pt` (provider token) es la constante
  `APP_STORE_PT` del script, vacía hasta que exista.

**QR**: `img/qr-descargar.svg` apunta a `/descargar` sin `?o=`. Para una
campaña, generarlo en una carpeta temporal (no agregar package.json acá):

    npx --yes qrcode@1.5.4 -t svg -e M -d 0B1342 -l FFFFFF \
      -o qr-bici.svg "https://univylabs.github.io/rodapp-releases/descargar?o=qr_bici"

**Vista previa (og:image)**: `img/og-descargar.png`, 1200×630, logo sobre #0B1342.
