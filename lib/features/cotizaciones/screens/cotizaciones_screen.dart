import 'package:flutter/material.dart';

class CotizacionScreen extends StatefulWidget {
  const CotizacionScreen({super.key});

  @override
  State<CotizacionScreen> createState() => _CotizacionScreenState();
}

class _CotizacionScreenState extends State<CotizacionScreen> {
  final List<Map<String, dynamic>> _productosDisponibles = [
    {'nombre': 'Vidrio templado', 'precio': 450.0, 'unidad': 'm2'},
    {'nombre': 'Aluminio anodizado', 'precio': 180.0, 'unidad': 'ml'},
  ];

  final List<Map<String, dynamic>> _cotizacionItems = [];

  Map<String, dynamic>? _productoSeleccionado;
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _largoController = TextEditingController(text: '1');
  final TextEditingController _anchoController = TextEditingController(text: '1');
  final TextEditingController _cantidadController = TextEditingController(text: '1');

  void _agregarProductoACotizacion() {
    if (_formKey.currentState!.validate() && _productoSeleccionado != null) {
      final largo = double.parse(_largoController.text);
      final ancho = double.parse(_anchoController.text);
      final cantidad = int.parse(_cantidadController.text);
      final producto = _productoSeleccionado!;

      double total = 0;
      if (producto['unidad'] == 'm2') {
        total = producto['precio'] * largo * ancho * cantidad;
      } else if (producto['unidad'] == 'ml') {
        total = producto['precio'] * largo * cantidad;
      }

      setState(() {
        _cotizacionItems.add({
          'producto': producto['nombre'],
          'unidad': producto['unidad'],
          'precio': producto['precio'],
          'largo': largo,
          'ancho': ancho,
          'cantidad': cantidad,
          'total': total,
        });

        _productoSeleccionado = null;
        _largoController.text = '1';
        _anchoController.text = '1';
        _cantidadController.text = '1';
      });

      Navigator.of(context).pop();
    }
  }

  void _mostrarFormularioAgregarProducto() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          top: 16,
          left: 16,
          right: 16,
        ),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                DropdownButtonFormField<Map<String, dynamic>>(
                  value: _productoSeleccionado,
                  hint: const Text('Selecciona un producto'),
                  items: _productosDisponibles.map((producto) {
                    return DropdownMenuItem(
                      value: producto,
                      child: Text('${producto['nombre']} - \$${producto['precio']} x ${producto['unidad']}'),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() => _productoSeleccionado = value);
                  },
                  validator: (value) =>
                      value == null ? 'Selecciona un producto' : null,
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _largoController,
                  decoration: const InputDecoration(labelText: 'Largo (m)'),
                  keyboardType: TextInputType.number,
                  validator: (value) => value == null || value.isEmpty ? 'Campo requerido' : null,
                ),
                if (_productoSeleccionado == null || _productoSeleccionado?['unidad'] == 'm2')
                  TextFormField(
                    controller: _anchoController,
                    decoration: const InputDecoration(labelText: 'Ancho (m)'),
                    keyboardType: TextInputType.number,
                    validator: (value) =>
                        value == null || value.isEmpty ? 'Campo requerido' : null,
                  ),
                TextFormField(
                  controller: _cantidadController,
                  decoration: const InputDecoration(labelText: 'Cantidad'),
                  keyboardType: TextInputType.number,
                  validator: (value) => value == null || value.isEmpty ? 'Campo requerido' : null,
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: _agregarProductoACotizacion,
                  child: const Text('Agregar'),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }

  double get _totalCotizacion {
    return _cotizacionItems.fold(0.0, (sum, item) => sum + item['total']);
  }

  @override
  void dispose() {
    _largoController.dispose();
    _anchoController.dispose();
    _cantidadController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cotización'),
        actions: [
          IconButton(
            onPressed: _mostrarFormularioAgregarProducto,
            icon: const Icon(Icons.add),
          )
        ],
      ),
      body: _cotizacionItems.isEmpty
          ? const Center(child: Text('No hay productos en la cotización.'))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: _cotizacionItems.length,
                    itemBuilder: (context, index) {
                      final item = _cotizacionItems[index];
                      return ListTile(
                        title: Text(item['producto']),
                        subtitle: Text(
                          'Largo: ${item['largo']} m, '
                          '${item['unidad'] == 'm2' ? 'Ancho: ${item['ancho']} m, ' : ''}'
                          'Cantidad: ${item['cantidad']}',
                        ),
                        trailing: Text('\$${item['total'].toStringAsFixed(2)}'),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(16),
                  alignment: Alignment.centerRight,
                  child: Text(
                    'Total: \$${_totalCotizacion.toStringAsFixed(2)}',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _mostrarFormularioAgregarProducto,
        child: const Icon(Icons.add),
      ),
    );
  }
}
