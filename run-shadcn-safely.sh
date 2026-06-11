#!/usr/bin/env bash
# ============================================================================
# run-shadcn-safely.sh — Workaround del bug de shadcn en monorepos pnpm.
#
# El problema: shadcn ejecuta `pnpm add ...` internamente con un contexto
# que solo ve el paquete local del workspace. Si el package.json de la app
# tiene deps "workspace:*" (como @vendora/ui), pnpm no las encuentra y
# falla con ERR_PNPM_WORKSPACE_PKG_NOT_FOUND.
#
# Este script:
#  1. Respalda el package.json original
#  2. Sustituye temporalmente las deps workspace:* sacándolas del paquete
#     (shadcn nunca las ve)
#  3. Ejecuta shadcn
#  4. Restaura el package.json original
#  5. Corre pnpm install para reconciliar
#
# Uso (desde apps/tu-tienda, apps/tu-consultorio, etc.):
#   ../../run-shadcn-safely.sh init
#   ../../run-shadcn-safely.sh add button input form dialog ...
# ============================================================================

set -euo pipefail

if [ ! -f "package.json" ]; then
  echo "❌ No estás en un directorio con package.json"
  echo "   Correlo desde apps/tu-tienda/ (o cualquier app del workspace)"
  exit 1
fi

if ! command -v node &> /dev/null; then
  echo "❌ node no está instalado"
  exit 1
fi

# Encontrar la raíz del workspace yendo hacia arriba
WORKSPACE_ROOT=""
DIR="$(pwd)"
while [ "$DIR" != "/" ]; do
  if [ -f "$DIR/pnpm-workspace.yaml" ]; then
    WORKSPACE_ROOT="$DIR"
    break
  fi
  DIR="$(dirname "$DIR")"
done

if [ -z "$WORKSPACE_ROOT" ]; then
  echo "❌ No se encontró pnpm-workspace.yaml subiendo desde $(pwd)"
  exit 1
fi

APP_DIR="$(pwd)"
APP_RELATIVE="${APP_DIR#$WORKSPACE_ROOT/}"

echo "  Workspace root: $WORKSPACE_ROOT"
echo "  App dir:        $APP_RELATIVE"
echo ""

# ---- 1. Backup del package.json ----
echo "→ Respaldando package.json original..."
cp package.json package.json.shadcn-backup

# ---- 2. Generar package.json temporal SIN deps workspace:* ----
echo "→ Sustituyendo deps workspace:* (shadcn no las verá)..."

# Usar Node.js para manipular el JSON (más portable que jq)
node -e '
const fs = require("fs");
const pkg = JSON.parse(fs.readFileSync("package.json", "utf8"));

// Filtrar dependencias workspace:*
if (pkg.dependencies) {
  const filtered = {};
  for (const [name, version] of Object.entries(pkg.dependencies)) {
    if (typeof version === "string" && version.startsWith("workspace:")) {
      console.error("  - removiendo temporalmente: " + name + " (" + version + ")");
    } else {
      filtered[name] = version;
    }
  }
  pkg.dependencies = filtered;
}

// Mismo tratamiento para devDependencies
if (pkg.devDependencies) {
  const filtered = {};
  for (const [name, version] of Object.entries(pkg.devDependencies)) {
    if (typeof version === "string" && version.startsWith("workspace:")) {
      console.error("  - removiendo temporalmente (dev): " + name + " (" + version + ")");
    } else {
      filtered[name] = version;
    }
  }
  pkg.devDependencies = filtered;
}

fs.writeFileSync("package.json", JSON.stringify(pkg, null, 2) + "\n");
'

# ---- 3. Trap para restaurar el package.json incluso si shadcn falla ----
restore_package_json() {
  echo ""
  echo "→ Restaurando package.json original..."
  if [ -f "package.json.shadcn-backup" ]; then
    mv package.json.shadcn-backup package.json
    echo "  ✓ Restaurado"
  fi
}
trap restore_package_json EXIT

# ---- 4. Ejecutar shadcn con los argumentos pasados ----
echo ""
echo "→ Ejecutando: pnpm dlx shadcn@latest $@"
echo "================================================================"

# Capturamos el exit code pero NO abortamos en error
set +e
pnpm dlx shadcn@latest "$@"
SHADCN_EXIT=$?
set -e

# Quitar trap, restore explícito antes de pnpm install
trap - EXIT
restore_package_json

echo ""
echo "================================================================"

# ---- 5. Reinstalar para reconciliar el workspace ----
echo "→ Reinstalando con pnpm install (reconciliando workspace)..."
cd "$WORKSPACE_ROOT"
pnpm install

echo ""
echo "================================================================"
if [ "$SHADCN_EXIT" -eq 0 ]; then
  echo "  ✅ shadcn completó exitosamente"
else
  echo "  ⚠️  shadcn salió con código $SHADCN_EXIT (revisa output arriba)"
fi
echo "================================================================"

exit "$SHADCN_EXIT"
