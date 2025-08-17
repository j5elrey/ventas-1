// lib/features/configuracion/screens/configuracion_screen.dart

import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';

class ConfiguracionScreen extends StatelessWidget {
  const ConfiguracionScreen({super.key});

  void _cargarDesdeExcel(BuildContext context) async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['xlsx'],
    );

    if (result != null) {
      final file = result.files.single;
      // Aquí deberías implementar la lógica de carga y parseo del archivo Excel
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Archivo cargado: ${file.name}')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Carga cancelada.')),
      );
    }
  }

  void _guardarConfiguracion(BuildContext context) {
    // Aquí puedes guardar la configuración ingresada
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Configuración guardada.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final nombreEmpresaController = TextEditingController();
    final telefonoController = TextEditingController();
    final correoController = TextEditingController();
    final direccionController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Configuración'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nombreEmpresaController,
              decoration: const InputDecoration(labelText: 'Nombre de la empresa'),
            ),
            TextField(
              controller: telefonoController,
              decoration: const InputDecoration(labelText: 'Teléfono'),
              keyboardType: TextInputType.phone,
            ),
            TextField(
              controller: correoController,
              decoration: const InputDecoration(labelText: 'Correo electrónico'),
              keyboardType: TextInputType.emailAddress,
            ),
            TextField(
              controller: direccionController,
              decoration: const InputDecoration(labelText: 'Dirección'),
              maxLines: 2,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () => _cargarDesdeExcel(context),
              icon: const Icon(Icons.upload_file),
              label: const Text('Cargar desde Excel'),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: () => _guardarConfiguracion(context),
              icon: const Icon(Icons.save),
              label: const Text('Guardar configuración'),
            ),
          ],
        ),
      ),
    );
  }
}
