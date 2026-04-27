import 'package:supabase_flutter/supabase_flutter.dart';

/// Punto de acceso único a Supabase en toda la app.

class SupabaseConfig {
  SupabaseConfig._();

  // credenciales del proyecto ecoPoli
  // Proyecto: ecoPoli | ID: hopmzhsovvntvfvwscxg | Región: us-east-2
  static const String _url = 'https://hopmzhsovvntvfvwscxg.supabase.co';
  static const String _anonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImhvcG16aHNvdnZudHZmdndzY3hnIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzY4NjcxOTEsImV4cCI6MjA5MjQ0MzE5MX0.zDcr-KYuQK60F6fClPsW9zWSuzhS7270gwYMFvRyujA';

  /// Inicializa Supabase. Se llama UNA sola vez al arrancar la app.
  static Future<void> initialize() async {
    await Supabase.initialize(
      url: _url,
      anonKey: _anonKey,
    );
  }

  /// Acceso rápido al cliente desde cualquier parte de la app.
  /// Uso: SupabaseConfig.client.from('usuarios')...
  static SupabaseClient get client => Supabase.instance.client;
}