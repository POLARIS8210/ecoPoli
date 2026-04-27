# Conexión a Supabase — EcoPoli

## Datos del proyecto

| Campo | Valor |
|---|---|
| Nombre del proyecto | ecoPoli |
| Project ID / Ref | `hopmzhsovvntvfvwscxg` |
| Región | `us-east-2` (US East - Ohio) |
| Estado | ACTIVE_HEALTHY |
| Host de base de datos | `db.hopmzhsovvntvfvwscxg.supabase.co` |
| Versión PostgreSQL | 17.6.1 |
| Creado el | 2026-04-22 |

## Credenciales

### URL del proyecto
```
https://hopmzhsovvntvfvwscxg.supabase.co
```

### Anon Key (legacy JWT)
```
eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImhvcG16aHNvdnZudHZmdndzY3hnIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzY4NjcxOTEsImV4cCI6MjA5MjQ0MzE5MX0.zDcr-KYuQK60F6fClPsW9zWSuzhS7270gwYMFvRyujA
```

### Publishable Key (recomendada para nuevas apps)
```
sb_publishable_E6uvDkYxAWkML9dNgyP8-A_sdZCEp_5
```

> La publishable key es más segura y permite rotación independiente. Se recomienda migrar a ella en futuras versiones.

## Configuración en Flutter

Las credenciales están configuradas en:
```
lib/config/supabase.dart
```

```dart
class SupabaseConfig {
  static const String _url = 'https://hopmzhsovvntvfvwscxg.supabase.co';
  static const String _anonKey = '<anon_key>';

  static Future<void> initialize() async {
    await Supabase.initialize(url: _url, anonKey: _anonKey);
  }

  static SupabaseClient get client => Supabase.instance.client;
}
```

Se inicializa en `main.dart` antes de `runApp()`:
```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SupabaseConfig.initialize();
  runApp(const MyApp());
}
```

## Acceso al cliente desde cualquier parte de la app

```dart
final client = SupabaseConfig.client;

// Ejemplo: leer usuarios
final data = await client.from('usuarios').select();
```

## Seguridad

- Las claves anon son seguras para el cliente porque RLS (Row Level Security) está habilitado en todas las tablas.
- Nunca exponer la `service_role` key en el código del cliente.
- Las claves están hardcodeadas en el código fuente — para producción considera usar `flutter_dotenv` o variables de entorno de CI/CD.
