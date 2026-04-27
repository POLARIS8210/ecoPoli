import 'package:flutter/material.dart';
import 'package:eco_poli/config/paleta_colores.dart';
import 'panel_control.dart';
import 'gestion_estudiantes.dart';

class PantallaGestionBares extends StatefulWidget {
  const PantallaGestionBares({super.key});

  @override
  State<PantallaGestionBares> createState() => _PantallaGestionBaresState();
}

class _PantallaGestionBaresState extends State<PantallaGestionBares> {
  final _busquedaController = TextEditingController();
  String _busqueda = '';

  // Datos de ejemplo — reemplazar con consulta Supabase
  final List<Map<String, String>> _bares = [
    {'nombre': 'Bar Central', 'ubicacion': 'Edificio A, Planta Baja', 'estado': 'activo'},
    {'nombre': 'Bar Norte', 'ubicacion': 'Facultad de Sistemas', 'estado': 'activo'},
    {'nombre': 'Bar Sur', 'ubicacion': 'Facultad de Civil', 'estado': 'inactivo'},
    {'nombre': 'Bar Este', 'ubicacion': 'Biblioteca Central', 'estado': 'activo'},
  ];

  List<Map<String, String>> get _filtrados {
    if (_busqueda.isEmpty) return _bares;
    return _bares
        .where((b) =>
            b['nombre']!.toLowerCase().contains(_busqueda.toLowerCase()) ||
            b['ubicacion']!.toLowerCase().contains(_busqueda.toLowerCase()))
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
          'Gestión de bares',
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
                hintText: 'Buscar bar...',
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
          // Encabezado
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
            child: Row(
              children: const [
                Expanded(
                  child: Text('Bar / Ubicación',
                      style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                          color: PaletaColores.textSecondary)),
                ),
                SizedBox(width: 80),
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
              itemBuilder: (context, i) => _filaBar(_filtrados[i]),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _mostrarDialogoAgregar(context),
        backgroundColor: PaletaColores.primary,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('Agregar bar',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
      ),
      bottomNavigationBar: _barraNavegacion(context, 2),
    );
  }

  Widget _filaBar(Map<String, String> bar) {
    final activo = bar['estado'] == 'activo';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFEEEEEE)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: PaletaColores.fieldBackground,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.store_outlined,
                color: PaletaColores.primary, size: 20),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(bar['nombre']!,
                    style: const TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 13,
                        color: PaletaColores.textPrimary)),
                Text(bar['ubicacion']!,
                    style: const TextStyle(
                        fontSize: 11, color: PaletaColores.textSecondary)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: activo
                  ? PaletaColores.fieldBackground
                  : const Color(0xFFFCE4EC),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              activo ? 'Activo' : 'Inactivo',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: activo
                    ? PaletaColores.primary
                    : const Color(0xFFD32F2F),
              ),
            ),
          ),
          const SizedBox(width: 4),
          IconButton(
            icon: const Icon(Icons.edit_outlined,
                size: 18, color: PaletaColores.primary),
            onPressed: () => _mostrarDialogoEditar(context, bar),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
          const SizedBox(width: 4),
          IconButton(
            icon: const Icon(Icons.delete_outline,
                size: 18, color: Color(0xFFD32F2F)),
            onPressed: () => _confirmarEliminar(context, bar),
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
      builder: (_) => _FormularioBar(
        titulo: 'Agregar bar',
        onGuardar: (datos) {
          setState(() => _bares.add(datos));
          Navigator.pop(context);
        },
      ),
    );
  }

  void _mostrarDialogoEditar(BuildContext context, Map<String, String> bar) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => _FormularioBar(
        titulo: 'Editar bar',
        inicial: bar,
        onGuardar: (datos) {
          setState(() {
            final idx = _bares.indexOf(bar);
            if (idx != -1) _bares[idx] = datos;
          });
          Navigator.pop(context);
        },
      ),
    );
  }

  void _confirmarEliminar(BuildContext context, Map<String, String> bar) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Eliminar bar'),
        content: Text('¿Eliminar "${bar['nombre']}"?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar')),
          TextButton(
            onPressed: () {
              setState(() => _bares.remove(bar));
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
class _FormularioBar extends StatefulWidget {
  final String titulo;
  final Map<String, String>? inicial;
  final void Function(Map<String, String>) onGuardar;

  const _FormularioBar({
    required this.titulo,
    required this.onGuardar,
    this.inicial,
  });

  @override
  State<_FormularioBar> createState() => _FormularioBarState();
}

class _FormularioBarState extends State<_FormularioBar> {
  late final TextEditingController _nombre;
  late final TextEditingController _ubicacion;
  late final TextEditingController _descripcion;

  @override
  void initState() {
    super.initState();
    _nombre = TextEditingController(text: widget.inicial?['nombre'] ?? '');
    _ubicacion =
        TextEditingController(text: widget.inicial?['ubicacion'] ?? '');
    _descripcion =
        TextEditingController(text: widget.inicial?['descripcion'] ?? '');
  }

  @override
  void dispose() {
    _nombre.dispose();
    _ubicacion.dispose();
    _descripcion.dispose();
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
          _campo(_nombre, 'Nombre del bar', Icons.store_outlined),
          const SizedBox(height: 12),
          _campo(_ubicacion, 'Ubicación', Icons.location_on_outlined),
          const SizedBox(height: 12),
          _campo(_descripcion, 'Descripción (opcional)', Icons.notes_outlined),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: () => widget.onGuardar({
                'nombre': _nombre.text,
                'ubicacion': _ubicacion.text,
                'descripcion': _descripcion.text,
                'estado': 'activo',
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
      } else if (i == 1) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
              builder: (_) => const PantallaGestionEstudiantes()),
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
