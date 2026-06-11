import { createAuthClient } from "better-auth/react"
import { organizationClient } from "better-auth/client/plugins"

export function createVendoraAuth(baseUrl: string) {
  return createAuthClient({
    baseURL: baseUrl,
    plugins: [organizationClient()],
  })
}

export type VendoraAuthClient = ReturnType<typeof createVendoraAuth>
