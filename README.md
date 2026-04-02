# neurodivert.org

Web de la Asociación Neurodiverts.

**Se acabó pedir permiso para existir.**

## Stack

- [Astro](https://astro.build) — framework
- [Cloudflare Pages](https://pages.cloudflare.com) — hosting
- Playfair Display + DM Sans — tipografía
- Rojo `#E8303A` · Negro `#1A1714` · Crema `#F5F2EC`

## Desarrollo

```bash
npm install
npm run dev
```

## Deploy

Push a `master` → Cloudflare Pages construye automáticamente.

```bash
git add .
git commit -m "descripción"
git push
```

## Estructura

```
src/
  components/     → Nav, Footer, GridBG, FloatingElements
  layouts/        → Layout.astro
  pages/          → Páginas de la web
  styles/         → global.css
public/           → favicon, imágenes
```

## Páginas

| Ruta | Contenido |
|------|-----------|
| `/` | Home — hero, manifiesto, preview secciones |
| `/quienes-somos` | Historia de Victorino, equipo |
| `/mision` | Manifiesto completo, hoja de ruta 6 fases |
| `/como-ayudar` | Donaciones, socios, voluntariado, empresas |
| `/comunidad` | Qué es, estado actual (honesto) |
| `/contacto` | Email directo, info |
| `/aviso-legal` | Aviso legal / RGPD |

---

Asociación Neurodiverts · Betanzos, Galicia · hola@neurodivert.org
