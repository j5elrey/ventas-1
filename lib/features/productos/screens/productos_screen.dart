import 'package:flutter/material.dart';

class ProductosScreen extends StatefulWidget {
  const ProductosScreen({super.key});

  @override
  State<ProductosScreen> createState() => _ProductosScreenState();
}

class _ProductosScreenState extends State<ProductosScreen> {
  final List<Map<String, dynamic>> _productos = [];

  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nombreController = TextEditingController();
  final TextEditingController _precioController = TextEditingController();

  String _tipoUnidad = 'm2'; // m2 o ml

  void _agregarProducto() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _productos.add({
          'nombre': _nombreController.text,
          'precio': double.tryParse(_precioController.text) ?? 0,
          'unidad': _tipoUnidad,
        });
        _nombreController.clear();
        _precioController.clear();
        _tipoUnidad = 'm2';
      });

      Navigator.of(context).pop(); // Cerrar el modal
    }
  }

  void _mostrarFormulario() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          left: 16,
          right: 16,
          top: 16,
        ),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: _nombreController,
                  decoration: const InputDecoration(labelText: 'Nombre del producto'),
                  validator: (value) =>
                      value == null || value.isEmpty ? 'Campo requerido' : null,
                ),
                TextFormField(
                  controller: _precioController,
                  decoration: const InputDecoration(labelText: 'Precio por unidad'),
                  keyboardType: TextInputType.number,
                  validator: (value) =>
                      value == null || value.isEmpty ? 'Campo requerido' : null,
                ),
                DropdownButtonFormField<String>(
                  value: _tipoUnidad,
                  decoration: const InputDecoration(labelText: 'Tipo de unidad'),
                  items: const [
                    DropdownMenuItem(value: 'm2', child: Text('Metro cuadrado (m²)')),
                    DropdownMenuItem(value: 'ml', child: Text('Metro lineal (ml)')),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => _tipoUnidad = value);
                    }
                  },
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: _agregarProducto,
                  child: const Text('Guardar Producto'),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _precioController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Productos'),
        actions: [
          IconButton(
            onPressed: _mostrarFormulario,
            icon: const Icon(Icons.add),
          )
        ],
      ),
      body: _productos.isEmpty
          ? const Center(child: Text('No hay productos registrados.'))
          : ListView.builder(
              itemCount: _productos.length,
              itemBuilder: (context, index) {
                final producto = _productos[index];
                return ListTile(
                  leading: const Icon(Icons.inventory),
                  title: Text(producto['nombre'] ?? ''),
                  subtitle: Text(
                    'Precio: \$${producto['precio'].toStringAsFixed(2)} por ${producto['unidad']}',
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _mostrarFormulario,
        child: const Icon(Icons.add),
      ),
    );
  }
}
