#!/bin/bash

echo "🚨 Reiniciando configuración de Git en WSL..."

# 1. Eliminar configuración global de Git
if [ -f ~/.gitconfig ]; then
  rm ~/.gitconfig
  echo "✔ Configuración global de Git eliminada (~/.gitconfig)"
else
  echo "ℹ No se encontró configuración global de Git"
fi

# 2. Eliminar credenciales almacenadas en cache (si usas credential helper)
if [ -d ~/.git-credentials ]; then
  rm -rf ~/.git-credentials
  echo "✔ Credenciales eliminadas (~/.git-credentials)"
fi

# 3. Eliminar configuración del repositorio actual
if [ -d .git ]; then
  rm -rf .git
  echo "✔ Carpeta .git eliminada del proyecto actual"
else
  echo "ℹ No se encontró carpeta .git en este proyecto"
fi

# 4. Mensaje final
echo "✅ Git ha sido reseteado. Ahora puedes inicializar tu repositorio con:"
echo "   git init"
echo "   git config --global user.name \"vendora\""
echo "   git config --global user.email \"vendoramsv@gmail.com\""
echo "   git add ."
echo "   git commit -m \"Primer commit\""
echo "   git branch -M main"
echo "   git remote add origin https://github.com/vendoramsv-bo/vendora-frontend.git"
echo "   git push -u origin main"
