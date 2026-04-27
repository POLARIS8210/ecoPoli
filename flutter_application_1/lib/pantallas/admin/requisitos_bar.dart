import 'package:flutter/material.dart';
import 'package:eco_poli/config/paleta_colores.dart';

class PantallaRequisitosBar extends StatelessWidget {
  const PantallaRequisitosBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PaletaColores.background,
      appBar: AppBar(
        backgroundColor: PaletaColores.background,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Requisitos',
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Tarjeta de información
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFE0E0E0)),
              ),
              child: const Text(
                'Para activar tu Perfil de Bar, es obligatorio adjuntar los permisos otorgados por la ESPOCH. Una vez validada tu documentación por el equipo técnico, se habilitarán tus funciones de administrador.',
                style: TextStyle(
                  fontSize: 15,
                  color: PaletaColores.textPrimary,
                  height: 1.6,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 24),
            // Lista de requisitos
            _itemRequisito(
              numero: '1',
              titulo: 'Permiso ESPOCH',
              descripcion: 'Documento oficial emitido por la institución',
              completado: false,
            ),
            const SizedBox(height: 12),
            _itemRequisito(
              numero: '2',
              titulo: 'Identificación del responsable',
              descripcion: 'Cédula de identidad vigente',
              completado: false,
            ),
            const SizedBox(height: 12),
            _itemRequisito(
              numero: '3',
              titulo: 'Ubicación verificada',
              descripcion: 'Coordenadas GPS del punto de reciclaje',
              completado: false,
            ),
            const SizedBox(height: 32),
            // Imagen ilustrativa
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Container(
                width: double.infinity,
                height: 160,
                color: PaletaColores.fieldBackground,
                child: const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.upload_file_outlined,
                          size: 48, color: PaletaColores.primary),
                      SizedBox(height: 8),
                      Text(
                        'Subir documentos',
                        style: TextStyle(
                            color: PaletaColores.primary,
                            fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),
            // Botón aceptar
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: PaletaColores.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                  elevation: 0,
                ),
                child: const Text(
                  'Aceptar',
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

  Widget _itemRequisito({
    required String numero,
    required String titulo,
    required String descripcion,
    required bool completado,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFEEEEEE)),
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: completado
                  ? PaletaColores.primary
                  : PaletaColores.fieldBackground,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: completado
                  ? const Icon(Icons.check, color: Colors.white, size: 16)
                  : Text(
                      numero,
                      style: const TextStyle(
                          color: PaletaColores.primary,
                          fontWeight: FontWeight.bold,
                          fontSize: 13),
                    ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(titulo,
                    style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                        color: PaletaColores.textPrimary)),
                Text(descripcion,
                    style: const TextStyle(
                        fontSize: 11, color: PaletaColores.textSecondary)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
