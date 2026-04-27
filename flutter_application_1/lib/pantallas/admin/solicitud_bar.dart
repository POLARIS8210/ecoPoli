import 'package:flutter/material.dart';
import 'package:eco_poli/config/paleta_colores.dart';
import 'requisitos_bar.dart';

class PantallaSolicitudBar extends StatefulWidget {
  const PantallaSolicitudBar({super.key});

  @override
  State<PantallaSolicitudBar> createState() => _PantallaSolicitudBarState();
}

class _PantallaSolicitudBarState extends State<PantallaSolicitudBar> {
  final _nombreController = TextEditingController();
  final _ubicacionController = TextEditingController();
  bool _cargando = false;

  @override
  void dispose() {
    _nombreController.dispose();
    _ubicacionController.dispose();
    super.dispose();
  }

  Future<void> _enviarSolicitud() async {
    if (_nombreController.text.isEmpty || _ubicacionController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Completa todos los campos')),
      );
      return;
    }
    setState(() => _cargando = true);
    await Future.delayed(const Duration(seconds: 1)); // simular envío
    setState(() => _cargando = false);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Solicitud enviada correctamente'),
          backgroundColor: PaletaColores.primary,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PaletaColores.background,
      appBar: AppBar(
        backgroundColor: PaletaColores.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: PaletaColores.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            const Text(
              'Solicitud para ser bar.',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: PaletaColores.textPrimary,
              ),
            ),
            const SizedBox(height: 28),
            // Campo nombre del bar
            _campo(
              controller: _nombreController,
              hint: 'Nombre del bar',
              icono: Icons.store_outlined,
            ),
            const SizedBox(height: 16),
            // Campo ubicación
            _campo(
              controller: _ubicacionController,
              hint: 'Ubicación',
              icono: Icons.location_on_outlined,
            ),
            const SizedBox(height: 28),
            // Botón añadir requisitos
            Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: PaletaColores.fieldBackground,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.add_circle_outline,
                        color: PaletaColores.primary),
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const PantallaRequisitosBar()),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                const Text(
                  'Añadir requisitos',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: PaletaColores.textPrimary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Botón ver requisitos
            OutlinedButton.icon(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => const PantallaRequisitosBar()),
              ),
              icon: const Icon(Icons.visibility_outlined,
                  size: 18, color: PaletaColores.textSecondary),
              label: const Text(
                'Ver Requisitos',
                style: TextStyle(color: PaletaColores.textSecondary),
              ),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Color(0xFFCAC4D0)),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(100)),
              ),
            ),
            const SizedBox(height: 40),
            // Botón solicitar
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _cargando ? null : _enviarSolicitud,
                style: ElevatedButton.styleFrom(
                  backgroundColor: PaletaColores.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                  elevation: 0,
                ),
                child: _cargando
                    ? const SizedBox(
                        height: 22,
                        width: 22,
                        child: CircularProgressIndicator(
                            color: Colors.white, strokeWidth: 2.5),
                      )
                    : const Text(
                        'Solicitar/Actualizar',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 15),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _campo({
    required TextEditingController controller,
    required String hint,
    required IconData icono,
  }) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(
            color: Color(0xFF2E6D33), fontSize: 15),
        suffixIcon: Icon(icono, color: PaletaColores.textSecondary),
        filled: true,
        fillColor: const Color(0xFFE3F2E3),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide:
              const BorderSide(color: PaletaColores.primary, width: 1.5),
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
    );
  }
}
