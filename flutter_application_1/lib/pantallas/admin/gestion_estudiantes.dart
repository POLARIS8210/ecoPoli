import 'package:flutter/material.dart';
import 'package:eco_poli/config/paleta_colores.dart';
import 'panel_control.dart';
import 'gestion_bares.dart';

class PantallaGestionEstudiantes extends StatefulWidget {
  const PantallaGestionEstudiantes({super.key});

  @override
  State<PantallaGestionEstudiantes> createState() =>
      _PantallaGestionEstudiantesState();
}

class _PantallaGestionEstudiantesState
    extends State<PantallaGestionEstudiantes> {
  final _busquedaController = TextEditingController();
  String _busqueda = '';

  // Datos de ejemplo — reemplazar con consulta Supabase
  final List<Map<String, String>> _estudiantes = [
    {'nombre': 'Ana Torres', 'cedula': '0601234567', 'carrera': 'Sistemas'},
    {'nombre': 'Luis Pérez', 'cedula': '0609876543', 'carrera': 'Civil'},
    {'nombre': 'María Gómez', 'cedula': '0605551234', 'carrera': 'Industrial'},
    {'nombre': 'Carlos Ruiz', 'cedula': '0603334455', 'carrera': 'Mecánica'},
    {'nombre': 'Sofía Lema', 'cedula': '0607778899', 'carrera': 'Química'},
  ];

  List<Map<String, String>> get _filtrados {
    if (_busqueda.isEmpty) return _estudiantes;
    return _estudiantes
        .where((e) =>
            e['nombre']!.toLowerCase().contains(_busqueda.toLowerCase()) ||
            e['cedula']!.contains(_busqueda))
        .toList();
  }

  @override
  void dispose() {
    _busquedaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PaletaColores.background,
      appBar: AppBar(
        backgroundColor: PaletaColores.background,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Gestión de estudiantes',
          style: TextStyle(
            color: PaletaColores.textPrimary,
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: PaletaColores.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          // Barra de búsqueda
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: TextField(
              controller: _busquedaController,
              onChanged: (v) => setState(() => _busqueda = v),
              decoration: InputDecoration(
                hintText: 'Buscar por nombre o cédula...',
                hintStyle: const TextStyle(
                    color: PaletaColores.textSecondary, fontSize: 14),
                prefixIcon: const Icon(Icons.search,
                    color: PaletaColores.textSecondary),
                filled: true,
                fillColor: PaletaColores.fieldBackground,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),
          // Encabezado de tabla
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
            child: Row(
              children: const [
                Expanded(
                  flex: 3,
                  child: Text('Estudiante',
                      style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                          color: PaletaColores.textSecondary)),
                ),
                Expanded(
                  flex: 2,
                  child: Text('Cédula',
                      style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                          color: PaletaColores.textSecondary)),
                ),
                SizedBox(width: 64),
              ],
            ),
          ),
          const Divider(height: 1),
          // Lista
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemCount: _filtrados.length,
              separatorBuilder: (_, __) => const SizedBox(height: 4),
              itemBuilder: (context, i) {
                final est = _filtrados[i];
                return _filaEstudiante(est);
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _mostrarDialogoAgregar(context),
        backgroundColor: PaletaColores.primary,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('Agregar',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
      ),
      bottomNavigationBar: _barraNavegacion(context, 1),
    );
  }

  Widget _filaEstudiante(Map<String, String> est) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFEEEEEE)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: PaletaColores.fieldBackground,
            child: Text(
              est['nombre']![0],
              style: const TextStyle(
                  color: PaletaColores.primary, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(est['nombre']!,
                    style: const TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 13,
                        color: PaletaColores.textPrimary)),
                Text(est['carrera']!,
                    style: const TextStyle(
                        fontSize: 11, color: PaletaColores.textSecondary)),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(est['cedula']!,
                style: const TextStyle(
                    fontSize: 12, color: PaletaColores.textSecondary)),
          ),
          IconButton(
            icon: const Icon(Icons.edit_outlined,
                size: 18, color: PaletaColores.primary),
            onPressed: () => _mostrarDialogoEditar(context, est),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
          const SizedBox(width: 8),
          IconButton(
            icon: const Icon(Icons.delete_outline,
                size: 18, color: Color(0xFFD32F2F)),
            onPressed: () => _confirmarEliminar(context, est),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
        ],
      ),
    );
  }

  void _mostrarDialogoAgregar(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => _FormularioEstudiante(
        titulo: 'Agregar estudiante',
        onGuardar: (datos) {
          setState(() => _estudiantes.add(datos));
          Navigator.pop(context);
        },
      ),
    );
  }

  void _mostrarDialogoEditar(
      BuildContext context, Map<String, String> est) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => _FormularioEstudiante(
        titulo: 'Editar estudiante',
        inicial: est,
        onGuardar: (datos) {
          setState(() {
            final idx = _estudiantes.indexOf(est);
            if (idx != -1) _estudiantes[idx] = datos;
          });
          Navigator.pop(context);
        },
      ),
    );
  }

  void _confirmarEliminar(BuildContext context, Map<String, String> est) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Eliminar estudiante'),
        content: Text('¿Eliminar a ${est['nombre']}?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar')),
          TextButton(
            onPressed: () {
              setState(() => _estudiantes.remove(est));
              Navigator.pop(context);
            },
            child: const Text('Eliminar',
                style: TextStyle(color: Color(0xFFD32F2F))),
          ),
        ],
      ),
    );
  }
}

// ── Formulario reutilizable ──────────────────────────────
class _FormularioEstudiante extends StatefulWidget {
  final String titulo;
  final Map<String, String>? inicial;
  final void Function(Map<String, String>) onGuardar;

  const _FormularioEstudiante({
    required this.titulo,
    required this.onGuardar,
    this.inicial,
  });

  @override
  State<_FormularioEstudiante> createState() => _FormularioEstudianteState();
}

class _FormularioEstudianteState extends State<_FormularioEstudiante> {
  late final TextEditingController _nombre;
  late final TextEditingController _cedula;
  late final TextEditingController _carrera;

  @override
  void initState() {
    super.initState();
    _nombre = TextEditingController(text: widget.inicial?['nombre'] ?? '');
    _cedula = TextEditingController(text: widget.inicial?['cedula'] ?? '');
    _carrera = TextEditingController(text: widget.inicial?['carrera'] ?? '');
  }

  @override
  void dispose() {
    _nombre.dispose();
    _cedula.dispose();
    _carrera.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 24,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.titulo,
              style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: PaletaColores.textPrimary)),
          const SizedBox(height: 20),
          _campo(_nombre, 'Nombre completo', Icons.person_outline),
          const SizedBox(height: 12),
          _campo(_cedula, 'Cédula', Icons.badge_outlined),
          const SizedBox(height: 12),
          _campo(_carrera, 'Carrera', Icons.school_outlined),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: () => widget.onGuardar({
                'nombre': _nombre.text,
                'cedula': _cedula.text,
                'carrera': _carrera.text,
              }),
              style: ElevatedButton.styleFrom(
                backgroundColor: PaletaColores.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Guardar',
                  style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _campo(
      TextEditingController ctrl, String hint, IconData icono) {
    return TextField(
      controller: ctrl,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(
            color: PaletaColores.textSecondary, fontSize: 14),
        prefixIcon: Icon(icono, color: PaletaColores.textSecondary, size: 20),
        filled: true,
        fillColor: PaletaColores.fieldBackground,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
    );
  }
}

// ── Barra de navegación compartida ──────────────────────
Widget _barraNavegacion(BuildContext context, int indiceActivo) {
  return BottomNavigationBar(
    currentIndex: indiceActivo,
    selectedItemColor: PaletaColores.primary,
    unselectedItemColor: PaletaColores.textSecondary,
    backgroundColor: Colors.white,
    type: BottomNavigationBarType.fixed,
    elevation: 8,
    onTap: (i) {
      if (i == 0) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
              builder: (_) => const PantallaAdminPanelControl()),
        );
      } else if (i == 2) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const PantallaGestionBares()),
        );
      }
    },
    items: const [
      BottomNavigationBarItem(
          icon: Icon(Icons.dashboard_outlined), label: 'Panel'),
      BottomNavigationBarItem(
          icon: Icon(Icons.people_outline), label: 'Estudiantes'),
      BottomNavigationBarItem(
          icon: Icon(Icons.store_outlined), label: 'Bares'),
      BottomNavigationBarItem(
          icon: Icon(Icons.person_outline), label: 'Perfil'),
    ],
  );
}
