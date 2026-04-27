# Arquitectura del Proyecto — EcoPoli

## Stack tecnológico

| Capa | Tecnología |
|---|---|
| Frontend | Flutter 3.x (Dart) |
| Backend | Supabase (PostgreSQL + Auth + Storage) |
| Autenticación | Supabase Auth |
| Navegación | go_router |
| Estado de sesión | shared_preferences |

## Estructura de carpetas (`lib/`)

```
lib/
├── config/
│   ├── supabase.dart        # Inicialización y cliente de Supabase
│   └── paleta_colores.dart  # Colores globales de la app
├── modelos/                 # Clases Dart que mapean las tablas de Supabase
├── pantallas/
│   ├── bienvenido.dart
│   ├── login.dart
│   └── registro.dart
├── servicios/
│   └── autenticacion.dart   # Lógica de auth (login, registro, logout)
└── main.dart                # Punto de entrada
```

## Roles de usuario

| Rol | Permisos |
|---|---|
| `estudiante` | Entregar botellas, canjear puntos, ver retos |
| `admin_bar` | Registrar entregas, gestionar productos de su bar |
| `super_admin` | Gestión completa: bares, usuarios, configuración de puntos, contenido IA |

## Flujo de autenticación

1. Usuario abre la app → `PantallaLogin`
2. Login con email/password via Supabase Auth
3. Al autenticarse, se consulta `usuarios` por `auth_id` para obtener el perfil y rol
4. Según el rol, se redirige a la pantalla correspondiente

## Convenciones de código

- Nombres de archivos: `snake_case`
- Nombres de clases: `PascalCase`
- Acceso a Supabase siempre a través de `SupabaseConfig.client`
- Servicios en `lib/servicios/` — nunca lógica de negocio en los widgets
