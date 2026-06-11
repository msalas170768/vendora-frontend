# vendora-frontend

Workspace de las 3 aplicaciones frontend de VENDORA: tu-tienda,
tu-consultorio y tu-restaurante.

## Instalación

```bash
pnpm install
pnpm codegen      # genera el cliente HTTP desde el OpenAPI del backend
```

## Desarrollo

```bash
pnpm dev:tienda         # arranca tu-tienda en :3001
pnpm dev:consultorio    # arranca tu-consultorio en :3002
pnpm dev:restaurante    # arranca tu-restaurante en :3003
```

## Comandos comunes

- `pnpm build` — build de todas las apps
- `pnpm type-check` — verificar tipos
- `pnpm lint` — linter en todos los paquetes y apps
- `pnpm codegen` — regenerar cliente HTTP desde el OpenAPI

## Estructura

- `packages/ui` — componentes Shadcn comunes
- `packages/api-client` — cliente HTTP generado desde OpenAPI
- `packages/auth` — wrapper Better-Auth client
- `packages/realtime` — cliente Socket.IO tipado
- `packages/shared` — hooks, utils, constantes
- `apps/tu-tienda` — app Next.js de comercio de barrio
- `apps/tu-consultorio` — app Next.js de consultorio médico
- `apps/tu-restaurante` — app Next.js de restaurante
