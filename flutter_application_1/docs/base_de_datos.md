# Esquema de Base de Datos — EcoPoli

Base de datos PostgreSQL 17 en Supabase. Todas las tablas tienen RLS habilitado.

## Diagrama de relaciones (resumen)

```
usuarios
  ├── bares (id_usuario)
  ├── entregas (id_usuario, registrado_por)
  ├── canjes (id_usuario)
  ├── historial_puntos (id_usuario)
  ├── reto_progreso (id_usuario)
  ├── solicitudes_bar (id_usuario, revisado_por)
  ├── contenido_ia (aprobado_por)
  └── configuracion_puntos (configurado_por)

bares
  ├── productos (id_bar)
  ├── entregas (id_bar)
  ├── canjes (id_bar)
  └── solicitudes_bar (id_bar_creado)

entregas
  ├── historial_puntos (id_entrega)
  └── configuracion_puntos (id_config)

canjes
  └── canje_prod (id_canje)

productos
  └── canje_prod (id_producto)

contenido_ia
  ├── retos_detalle (id_contenido)
  └── reto_progreso (id_contenido)
```

---

## Tablas

### `usuarios`
Tabla principal de usuarios de la app. Vinculada con Supabase Auth mediante `auth_id`.

| Columna | Tipo | Notas |
|---|---|---|
| `id_usuario` | uuid (PK) | Auto-generado |
| `auth_id` | uuid | Único — vincula con `auth.users` |
| `nombre` | varchar | |
| `apellido` | varchar | |
| `cedula` | varchar | Único, nullable |
| `correo` | varchar | Único |
| `carrera` | varchar | Nullable |
| `rol` | enum `rol_usuario` | `estudiante` \| `admin_bar` \| `super_admin` — default: `estudiante` |
| `cant_puntos` | int | Default 0, >= 0 |
| `estado_usuario` | bool | Default true |
| `fecha_creacion` | timestamptz | Default now() |
| `fecha_actualizacion` | timestamptz | Default now() |

---

### `bares`
Puntos de reciclaje registrados en el sistema.

| Columna | Tipo | Notas |
|---|---|---|
| `id_bar` | uuid (PK) | |
| `id_usuario` | uuid (FK → usuarios) | Administrador del bar |
| `nombre` | varchar | |
| `descripcion` | text | Nullable |
| `latitud` | numeric | |
| `longitud` | numeric | |
| `imagen_bar` | text | URL, nullable |
| `estado_bar` | bool | Default true |
| `fecha_creacion` | timestamptz | |
| `fecha_actualizacion` | timestamptz | |

---

### `productos`
Productos canjeables disponibles en cada bar.

| Columna | Tipo | Notas |
|---|---|---|
| `id_producto` | uuid (PK) | |
| `id_bar` | uuid (FK → bares) | |
| `nombre` | varchar | |
| `descripcion` | text | Nullable |
| `puntos_costo` | int | > 0 |
| `stock` | int | >= 0, default 0 |
| `imagen_prod` | text | URL, nullable |
| `estado_prod` | bool | Default true |
| `fecha_creacion` | timestamptz | |
| `fecha_actualizacion` | timestamptz | |

---

### `entregas`
Registro de botellas entregadas por un usuario en un bar.

| Columna | Tipo | Notas |
|---|---|---|
| `id_entrega` | uuid (PK) | |
| `id_usuario` | uuid (FK → usuarios) | Quien entrega |
| `id_bar` | uuid (FK → bares) | Donde se entrega |
| `registrado_por` | uuid (FK → usuarios) | Admin que registra |
| `id_config` | uuid (FK → configuracion_puntos) | Nullable |
| `cantidad_botellas` | int | > 0 |
| `puntos_asignados` | int | >= 0, nullable |
| `estado` | enum `estado_entrega` | `pendiente` \| `validada` \| `rechazada` |
| `observaciones` | text | Nullable |
| `fecha_entrega` | timestamptz | Default now() |
| `fecha_validacion` | timestamptz | Nullable |

---

### `historial_puntos`
Registro de todos los movimientos de puntos (ganancias y gastos).

| Columna | Tipo | Notas |
|---|---|---|
| `id_historial` | uuid (PK) | |
| `id_usuario` | uuid (FK → usuarios) | |
| `id_entrega` | uuid (FK → entregas) | Nullable |
| `id_canje` | uuid | Nullable |
| `puntos` | int | Positivo = ganancia, negativo = gasto |
| `descripcion` | text | Nullable |
| `saldo_post` | int | Saldo después del movimiento |
| `fecha_creacion` | timestamptz | |

---

### `canjes`
Solicitudes de canje de puntos por productos.

| Columna | Tipo | Notas |
|---|---|---|
| `id_canje` | uuid (PK) | |
| `id_usuario` | uuid (FK → usuarios) | |
| `id_bar` | uuid (FK → bares) | |
| `codigo_seguridad` | varchar | Único, auto-generado (8 chars) |
| `puntos_usados` | int | > 0 |
| `estado` | enum `estado_canje` | `pendiente` \| `confirmado` \| `expirado` \| `cancelado` |
| `fecha_canje` | timestamptz | |
| `fecha_confirmacion` | timestamptz | Nullable |
| `fecha_expiracion` | timestamptz | Default now() + 24h |

---

### `canje_prod`
Tabla intermedia: productos incluidos en cada canje.

| Columna | Tipo | Notas |
|---|---|---|
| `id_canje_prod` | uuid (PK) | |
| `id_canje` | uuid (FK → canjes) | |
| `id_producto` | uuid (FK → productos) | |
| `cantidad` | int | > 0, default 1 |
| `puntos_unitarios` | int | > 0 |

---

### `configuracion_puntos`
Configuración de cuántos puntos vale cada botella reciclada.

| Columna | Tipo | Notas |
|---|---|---|
| `id_config` | uuid (PK) | |
| `puntos_por_botella` | int | > 0 |
| `configurado_por` | uuid (FK → usuarios) | Super admin |
| `vigente` | bool | Default true |
| `fecha_inicio` | timestamptz | |
| `fecha_fin` | timestamptz | Nullable |
| `motivo` | text | Nullable |

---

### `contenido_ia`
Contenido generado por IA (retos y tips ecológicos).

| Columna | Tipo | Notas |
|---|---|---|
| `id_contenido` | uuid (PK) | |
| `tipo` | enum `tipo_contenido_ia` | `reto` \| `tip` |
| `semana` | int | 1–53 |
| `titulo` | varchar | |
| `descripcion` | text | |
| `estado` | enum `estado_contenido` | `borrador` \| `aprobado` \| `rechazado` \| `archivado` |
| `aprobado_por` | uuid (FK → usuarios) | Nullable |
| `fecha_generacion` | timestamptz | |
| `fecha_revision` | timestamptz | Nullable |

---

### `retos_detalle`
Detalles adicionales para contenido de tipo `reto`.

| Columna | Tipo | Notas |
|---|---|---|
| `id_contenido` | uuid (PK, FK → contenido_ia) | |
| `puntos_recompensa` | int | > 0 |
| `meta_botellas` | int | > 0 |
| `dificultad` | enum `dificultad_reto` | `facil` \| `medio` \| `dificil` |
| `instrucciones` | text | Nullable |

---

### `reto_progreso`
Progreso de cada usuario en los retos activos.

| Columna | Tipo | Notas |
|---|---|---|
| `id_progreso` | uuid (PK) | |
| `id_contenido` | uuid (FK → contenido_ia) | |
| `id_usuario` | uuid (FK → usuarios) | |
| `botellas_actuales` | int | >= 0, default 0 |
| `estado` | enum `estado_reto` | `en_progreso` \| `completado` \| `expirado` |
| `puntos_otorgados` | int | >= 0, default 0 |
| `fecha_inicio` | timestamptz | |
| `fecha_completado` | timestamptz | Nullable |

---

### `solicitudes_bar`
Solicitudes de usuarios para registrar un nuevo bar de reciclaje.

| Columna | Tipo | Notas |
|---|---|---|
| `id_solicitud` | uuid (PK) | |
| `id_usuario` | uuid (FK → usuarios) | Quien solicita |
| `nombre_bar` | varchar | |
| `descripcion` | text | |
| `latitud` | numeric | |
| `longitud` | numeric | |
| `referencia` | text | Nullable |
| `imagen_url` | text | Nullable |
| `estado` | enum `estado_solicitud` | `pendiente` \| `en_revision` \| `aprobada` \| `rechazada` |
| `revisado_por` | uuid (FK → usuarios) | Nullable |
| `razon_rechazo` | text | Nullable |
| `id_bar_creado` | uuid (FK → bares) | Nullable — bar creado si fue aprobada |
| `fecha_solicitud` | timestamptz | |
| `fecha_revision` | timestamptz | Nullable |

---

## Enums definidos

| Enum | Valores |
|---|---|
| `rol_usuario` | `estudiante`, `admin_bar`, `super_admin` |
| `estado_entrega` | `pendiente`, `validada`, `rechazada` |
| `estado_canje` | `pendiente`, `confirmado`, `expirado`, `cancelado` |
| `tipo_contenido_ia` | `reto`, `tip` |
| `estado_contenido` | `borrador`, `aprobado`, `rechazado`, `archivado` |
| `dificultad_reto` | `facil`, `medio`, `dificil` |
| `estado_reto` | `en_progreso`, `completado`, `expirado` |
| `estado_solicitud` | `pendiente`, `en_revision`, `aprobada`, `rechazada` |
