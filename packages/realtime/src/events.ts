// Catálogo de eventos emitidos por el backend de VENDORA.
// Reemplazar `unknown` por los tipos reales (idealmente importados del
// paquete @vendora/api-types cuando el backend lo publique).

export interface ServerToClientEvents {
  // ---- Tenant ----
  "tenant:actualizado": (payload: unknown) => void
  "tenant:eliminado": (payload: unknown) => void
  "tenant:miembro:unido": (payload: unknown) => void
  "tenant:miembro:removido": (payload: unknown) => void

  // ---- Catálogo ----
  "catalogo:producto:creado": (payload: unknown) => void
  "catalogo:producto:actualizado": (payload: unknown) => void
  "catalogo:categoria:creada": (payload: unknown) => void
  "catalogo:categoria:actualizada": (payload: unknown) => void
  "catalogo:oferta:creada": (payload: unknown) => void
  "catalogo:oferta:actualizada": (payload: unknown) => void
  "catalogo:actividad:creada": (payload: unknown) => void

  // ---- Almacén ----
  "almacen:stock:critico": (payload: unknown) => void
  "almacen:stock:normalizado": (payload: unknown) => void
  "almacen:insumo:stock:critico": (payload: unknown) => void
  "almacen:insumo:stock:normalizado": (payload: unknown) => void

  // ---- Ventas ----
  "ventas:caja:abierta": (payload: unknown) => void
  "ventas:caja:cerrada": (payload: unknown) => void
  "ventas:venta:creada": (payload: unknown) => void
  "ventas:cliente:creado": (payload: unknown) => void
  "ventas:cliente:actualizado": (payload: unknown) => void
  "ventas:proveedor:creado": (payload: unknown) => void
  "ventas:proveedor:actualizado": (payload: unknown) => void
  "ventas:compra:creada": (payload: unknown) => void
  "ventas:compra:actualizada": (payload: unknown) => void
  "ventas:compra:confirmada": (payload: unknown) => void
  "ventas:pedido:actualizado": (payload: unknown) => void

  // ---- Tienda (vitrina) ----
  "tienda:configuracion:actualizada": (payload: unknown) => void
  "tienda:destacados:actualizados": (payload: unknown) => void
  "tienda:nuevo:seguidor": (payload: unknown) => void
  "tienda:nueva:valoracion": (payload: unknown) => void
  "tienda:nuevo:comentario": (payload: unknown) => void
  "tienda:nueva:pregunta": (payload: unknown) => void

  // ---- Consultorio ----
  "consultorio:cita:creada": (payload: unknown) => void
  "consultorio:historia:created": (payload: unknown) => void
  "consultorio:receta:emitida": (payload: unknown) => void

  // ---- Restaurante ----
  "restaurante:reserva:creada": (payload: unknown) => void
  "restaurante:reserva:actualizada": (payload: unknown) => void

  // ---- Social ----
  "social:reaccion": (payload: unknown) => void
  "social:comentario": (payload: unknown) => void
  "social:valoracion": (payload: unknown) => void
}

export interface ClientToServerEvents {
  // El backend no recibe eventos del cliente vía socket por ahora.
}
