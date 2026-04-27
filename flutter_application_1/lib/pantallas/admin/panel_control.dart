import 'package:flutter/material.dart';
import 'package:eco_poli/config/paleta_colores.dart';
import 'gestion_estudiantes.dart';
import 'gestion_bares.dart';

class PantallaAdminPanelControl extends StatelessWidget {
  const PantallaAdminPanelControl({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PaletaColores.background,
      appBar: AppBar(
        backgroundColor: PaletaColores.background,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Panel de control',
          style: TextStyle(
            color: PaletaColores.textPrimary,
            fontWeight: FontWeight.w600,
            fontSize: 20,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: PaletaColores.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            // Estadísticas rápidas
            Row(
              children: [
                _tarjetaEstadistica(
                  icono: Icons.people_outline,
                  titulo: 'Estudiantes',
                  valor: '—',
                ),
                const SizedBox(width: 16),
                _tarjetaEstadistica(
                  icono: Icons.store_outlined,
                  titulo: 'Bares',
                  valor: '—',
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                _tarjetaEstadistica(
                  icono: Icons.recycling,
                  titulo: 'Entregas',
                  valor: '—',
                ),
                const SizedBox(width: 16),
                _tarjetaEstadistica(
                  icono: Icons.emoji_events_outlined,
                  titulo: 'Canjes',
                  valor: '—',
                ),
              ],
            ),
            const SizedBox(height: 32),
            const Text(
              'Gestión',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: PaletaColores.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            // Botones de navegación
            _botonAccion(
              context: context,
              icono: Icons.people,
              titulo: 'Gestión de estudiantes',
              subtitulo: 'Ver, editar y eliminar estudiantes',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const PantallaGestionEstudiantes(),
                ),
              ),
            ),
            const SizedBox(height: 12),
            _botonAccion(
              context: context,
              icono: Icons.store,
              titulo: 'Gestión de bares',
              subtitulo: 'Administrar puntos de reciclaje',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const PantallaGestionBares(),
                ),
              ),
            ),
            const SizedBox(height: 12),
            _botonAccion(
              context: context,
              icono: Icons.settings_outlined,
              titulo: 'Configuración de puntos',
              subtitulo: 'Puntos por botella reciclada',
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Próximamente')),
                );
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: _barraNavegacion(context, 0),
    );
  }

  Widget _tarjetaEstadistica({
    required IconData icono,
    required String titulo,
    required String valor,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: PaletaColores.fieldBackground,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icono, color: PaletaColores.primary, size: 28),
            const SizedBox(height: 8),
            Text(
              valor,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: PaletaColores.textPrimary,
              ),
            ),
            Text(
              titulo,
              style: const TextStyle(
                fontSize: 12,
                color: PaletaColores.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _botonAccion({
    required BuildContext context,
    required IconData icono,
    required String titulo,
    required String subtitulo,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFE0E0E0)),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: PaletaColores.fieldBackground,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icono, color: PaletaColores.primary, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    titulo,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      color: PaletaColores.textPrimary,
                    ),
                  ),
                  Text(
                    subtitulo,
                    style: const TextStyle(
                      fontSize: 12,
                      color: PaletaColores.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: PaletaColores.textSecondary),
          ],
        ),
      ),
    );
  }
}

Widget _barraNavegacion(BuildContext context, int indiceActivo) {
  return BottomNavigationBar(
    currentIndex: indiceActivo,
    selectedItemColor: PaletaColores.primary,
    unselectedItemColor: PaletaColores.textSecondary,
    backgroundColor: Colors.white,
    type: BottomNavigationBarType.fixed,
    elevation: 8,
    onTap: (i) {
      if (i == 1) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const PantallaGestionEstudiantes()),
        );
      } else if (i == 2) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const PantallaGestionBares()),
        );
      }
    },
    items: const [
      BottomNavigationBarItem(icon: Icon(Icons.dashboard_outlined), label: 'Panel'),
      BottomNavigationBarItem(icon: Icon(Icons.people_outline), label: 'Estudiantes'),
      BottomNavigationBarItem(icon: Icon(Icons.store_outlined), label: 'Bares'),
      BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Perfil'),
    ],
  );
}
