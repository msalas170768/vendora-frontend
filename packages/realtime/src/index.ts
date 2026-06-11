import { io, Socket } from "socket.io-client"
import type { ServerToClientEvents, ClientToServerEvents } from "./events"

export function createRealtimeClient(url: string, token?: string) {
  return io(url, {
    auth: token ? { token } : undefined,
    transports: ["websocket"],
    autoConnect: false,
  }) as Socket<ServerToClientEvents, ClientToServerEvents>
}

export type RealtimeClient = ReturnType<typeof createRealtimeClient>
export type { ServerToClientEvents, ClientToServerEvents } from "./events"
