#!/bin/bash
# ============================================================
# NEURODIVERT.ORG — Setup completo del proyecto Astro
# Ejecuta esto desde la carpeta donde quieras crear el proyecto
# (al mismo nivel que tu carpeta victorinisimo)
#
# USO:
#   cd ~/ruta/donde/tienes/victorinisimo
#   chmod +x setup.sh
#   ./setup.sh
#
# O si prefieres hacerlo manual, simplemente ejecuta:
#   npm create astro@latest neurodivert -- --template minimal --no-install
#   cd neurodivert
#   npm install
#   Y luego copia los archivos que te doy
# ============================================================

echo ""
echo "╔══════════════════════════════════════════════╗"
echo "║  🔴 NEURODIVERT.ORG — Creando proyecto...   ║"
echo "╚══════════════════════════════════════════════╝"
echo ""

# Crear estructura de directorios
mkdir -p neurodivert/src/{assets,components,layouts,pages,styles}
mkdir -p neurodivert/public

cd neurodivert

# Crear package.json
cat > package.json << 'PKGJSON'
{
  "name": "neurodivert",
  "type": "module",
  "version": "1.0.0",
  "scripts": {
    "dev": "astro dev",
    "start": "astro dev",
    "build": "astro build",
    "preview": "astro preview",
    "astro": "astro"
  },
  "dependencies": {
    "astro": "^5.8.0"
  }
}
PKGJSON

# Crear astro.config.mjs
cat > astro.config.mjs << 'ASTROCONFIG'
import { defineConfig } from 'astro/config';

export default defineConfig({
  site: 'https://neurodivert.org',
  output: 'static',
});
ASTROCONFIG

# Crear tsconfig.json
cat > tsconfig.json << 'TSCONFIG'
{
  "extends": "astro/tsconfigs/strict",
  "compilerOptions": {
    "baseUrl": ".",
    "paths": {
      "@/*": ["src/*"]
    }
  }
}
TSCONFIG

# Crear .gitignore
cat > .gitignore << 'GITIGNORE'
# build output
dist/

# dependencies
node_modules/

# logs
npm-debug.log*
yarn-debug.log*
yarn-error.log*
pnpm-debug.log*

# environment variables
.env
.env.production

# macOS
.DS_Store

# IDE
.vscode/
*.swp
*.swo
GITIGNORE

echo "✅ Estructura base creada"
echo ""
echo "📦 Instalando dependencias..."
npm install

echo ""
echo "╔══════════════════════════════════════════════╗"
echo "║  ✅ Proyecto creado correctamente            ║"
echo "║                                              ║"
echo "║  Ahora copia los archivos .astro y .css      ║"
echo "║  que te doy en la conversación a:            ║"
echo "║                                              ║"
echo "║  neurodivert/src/layouts/Layout.astro         ║"
echo "║  neurodivert/src/styles/global.css            ║"
echo "║  neurodivert/src/components/*.astro            ║"
echo "║  neurodivert/src/pages/*.astro                 ║"
echo "║                                              ║"
echo "║  Después:                                    ║"
echo "║    cd neurodivert                            ║"
echo "║    npm run dev                               ║"
echo "║                                              ║"
echo "║  🔴 neurodivert.org                          ║"
echo "╚══════════════════════════════════════════════╝"
