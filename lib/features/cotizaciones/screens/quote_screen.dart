// lib/screens/quote_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/models/product_model.dart';
import '../models/client.dart';



class QuoteScreen extends StatefulWidget {
  const QuoteScreen({super.key});

  @override
  State<QuoteScreen> createState() => _QuoteScreenState();
}

class _QuoteScreenState extends State<QuoteScreen> {
  Product? selectedProduct;
  Client? selectedClient;
  double largo = 1.0;
  double ancho = 1.0;
  int cantidad = 1;
  double total = 0.0;
  DateTime? entrega;

  void calcularTotal() {
    if (selectedProduct == null) return;

    double baseCosto;
    if (selectedProduct!.tipo == 'm²') {
      baseCosto = largo * ancho * selectedProduct!.precio;
    } else {
      baseCosto = (largo + ancho) * 2 * selectedProduct!.precio;
    }

    setState(() {
      total = baseCosto * cantidad;
    });
  }

  @override
  void initState() {
    super.initState();
    calcularTotal();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Crear Cotización')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Selección de producto
            ListTile(
              title: const Text('Producto'),
              subtitle: Text(selectedProduct?.nombre ?? 'Selecciona un producto'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                // Navegar a pantalla de productos
              },
            ),
            const SizedBox(height: 10),

            // Selección de cliente
            ListTile(
              title: const Text('Cliente'),
              subtitle: Text(selectedClient?.nombre ?? 'Selecciona un cliente'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                // Navegar a pantalla de clientes
              },
            ),
            const SizedBox(height: 10),

            // Campos de largo, ancho, cantidad
            Row(
              children: [
                Expanded(
                  child: TextField(
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Largo (m)'),
                    onChanged: (v) {
                      setState(() {
                        largo = double.tryParse(v) ?? 1.0;
                        calcularTotal();
                      });
                    },
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Ancho (m)'),
                    onChanged: (v) {
                      setState(() {
                        ancho = double.tryParse(v) ?? 1.0;
                        calcularTotal();
                      });
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            TextField(
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Cantidad'),
              onChanged: (v) {
                setState(() {
                  cantidad = int.tryParse(v) ?? 1;
                  calcularTotal();
                });
              },
            ),
            const SizedBox(height: 20),

            // Selección de fecha de entrega
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  entrega != null
                      ? 'Entrega: \${entrega!.toLocal().toString().split(' ')[0]}'
                      : 'Selecciona fecha de entrega',
                ),
                ElevatedButton(
                  onPressed: () async {
                    final fecha = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime.now(),
                      lastDate: DateTime(2100),
                    );
                    if (fecha != null) {
                      setState(() {
                        entrega = fecha;
                      });
                    }
                  },
                  child: const Text('Calendario'),
                ),
              ],
            ),

            const SizedBox(height: 20),
            // Total
            Text(
              'Total: \$\${total.toStringAsFixed(2)} MXN',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),
            ElevatedButton.icon(
              icon: const Icon(Icons.picture_as_pdf),
              label: const Text('Generar Cotización en PDF'),
              onPressed: () {
                // Generar y compartir PDF
              },
            ),
          ],
        ),
      ),
    );
  }
}
