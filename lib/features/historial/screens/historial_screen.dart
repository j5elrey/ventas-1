// lib/features/historial/screens/historial_screen.dart

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class HistorialScreen extends StatelessWidget {
  const HistorialScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cotizaciones = [
      {
        'id': 'COT001',
        'cliente': 'Juan Pérez',
        'fecha': DateTime.now().subtract(const Duration(days: 1)),
        'estatus': 'Enviada',
        'total': 3200.0
      },
      {
        'id': 'COT002',
        'cliente': 'Ana López',
        'fecha': DateTime.now().subtract(const Duration(days: 2)),
        'estatus': 'Pendiente',
        'total': 1870.0
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Historial de Cotizaciones'),
      ),
      body: ListView.builder(
        itemCount: cotizaciones.length,
        itemBuilder: (context, index) {
          final cotizacion = cotizaciones[index];
          final fecha = DateFormat('dd/MM/yyyy').format(cotizacion['fecha'] as DateTime);

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              title: Text('${cotizacion['id']} - ${cotizacion['cliente']}'),
              subtitle: Text('Fecha: $fecha\nTotal: \$${cotizacion['total']} MXN'),
              trailing: PopupMenuButton<String>(
                onSelected: (value) {
                  if (value == 'convertir') {
                    // Acción para convertir a venta
                  } else if (value == 'enviada') {
                    // Acción para marcar como enviada
                  }
                },
                itemBuilder: (context) => [
                  const PopupMenuItem(
                    value: 'enviada',
                    child: Text('Marcar como Enviada'),
                  ),
                  const PopupMenuItem(
                    value: 'convertir',
                    child: Text('Convertir a Venta'),
                  ),
                ],
              ),
              onTap: () {
                // Navegar a detalle o mostrar cotización
              },
            ),
          );
        },
      ),
    );
  }
}
