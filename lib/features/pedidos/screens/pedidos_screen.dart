// lib/features/pedidos/screens/pedidos_screen.dart

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class PedidosScreen extends StatelessWidget {
  const PedidosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final pedidos = [
      {
        'id': 'PED001',
        'cliente': 'Juan Pérez',
        'estatus': 'En proceso',
        'fechaEntrega': DateTime.now().add(const Duration(days: 3)),
      },
      {
        'id': 'PED002',
        'cliente': 'Ana López',
        'estatus': 'Entregado',
        'fechaEntrega': DateTime.now().subtract(const Duration(days: 2)),
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pedidos'),
      ),
      body: ListView.builder(
        itemCount: pedidos.length,
        itemBuilder: (context, index) {
          final pedido = pedidos[index];
          final fecha = DateFormat('dd/MM/yyyy').format(pedido['fechaEntrega'] as DateTime);

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              title: Text('${pedido['id']} - ${pedido['cliente']}'),
              subtitle: Text('Fecha de entrega: $fecha\nEstatus: ${pedido['estatus']}'),
              trailing: IconButton(
                icon: const Icon(Icons.receipt_long),
                onPressed: () {
                  // Aquí se puede abrir la vista del ticket generado
                },
              ),
              onTap: () {
                // Ver detalles del pedido (puede abrir un modal o pantalla nueva)
              },
            ),
          );
        },
      ),
    );
  }
}
