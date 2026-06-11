import createClient from "openapi-fetch"
// Los tipos generados aparecen tras correr `pnpm codegen`
// import type { paths } from "./generated/schema"

export interface ApiClientOptions {
  baseUrl: string
  getToken?: () => string | undefined
}

export function createApiClient(opts: ApiClientOptions) {
  // return createClient<paths>({ ... })  ← descomenta tras correr codegen
  return createClient({
    baseUrl: opts.baseUrl,
    fetch: async (input, init) => {
      const headers = new Headers(init?.headers)
      const token = opts.getToken?.()
      if (token) headers.set("Authorization", `Bearer ${token}`)
      return fetch(input, { ...init, headers, credentials: "include" })
    },
  })
}

export type ApiClient = ReturnType<typeof createApiClient>
