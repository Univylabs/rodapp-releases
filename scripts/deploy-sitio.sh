#!/usr/bin/env bash
# Publica el sitio de RodaApp en Cloudflare Pages (proyecto "rodaapp" →
# rodaapp.pages.dev / rodaapp.univylabs.com). Sube SOLO los archivos públicos
# (sin .git, README ni scripts). Autenticación: `npx wrangler login` (OAuth en el
# navegador); nunca tokens en la terminal ni en archivos.
set -euo pipefail
cd "$(dirname "$0")/.."
SALIDA=.deploy
rm -rf "$SALIDA" && mkdir -p "$SALIDA"
cp descargar.html privacidad.html eliminar-cuenta.html seguridad-infantil.html style.css "$SALIDA"/
cp -R img "$SALIDA"/
# Raíz del dominio → /descargar
printf '/ /descargar 302\n' > "$SALIDA/_redirects"
npx --yes wrangler@4.171.1 pages deploy "$SALIDA" --project-name rodaapp --branch main --commit-dirty=true
