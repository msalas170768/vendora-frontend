export const ZONA_HORARIA_DEFECTO = "America/La_Paz"

export function formatearMoneda(valor: number, moneda = "BOB") {
  return new Intl.NumberFormat("es-BO", {
    style: "currency",
    currency: moneda,
  }).format(valor)
}

// Más utils/hooks/constantes se agregan acá según necesidad.
