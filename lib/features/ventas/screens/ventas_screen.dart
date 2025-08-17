import 'package:flutter/material.dart';

class VentaScreen extends StatefulWidget {
  const VentaScreen({super.key});

  @override
  State<VentaScreen> createState() => _VentaScreenState();
}

class _VentaScreenState extends State<VentaScreen> {
  final List<Map<String, dynamic>> _productosDisponibles = [
    {'nombre': 'Vidrio templado', 'precio': 450.0, 'unidad': 'm2'},
    {'nombre': 'Aluminio anodizado', 'precio': 180.0, 'unidad': 'ml'},
  ];

  final List<Map<String, dynamic>> _ventaItems = [];

  Map<String, dynamic>? _productoSeleccionado;
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _largoController = TextEditingController(text: '1');
  final TextEditingController _anchoController = TextEditingController(text: '1');
  final TextEditingController _cantidadController = TextEditingController(text: '1');

  void _agregarProductoAVenta() {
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
        _ventaItems.add({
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
                  validator: (value) =>
                      value == null || value.isEmpty ? 'Campo requerido' : null,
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
                  validator: (value) =>
                      value == null || value.isEmpty ? 'Campo requerido' : null,
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: _agregarProductoAVenta,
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

  void _mostrarOpcionesDePago() {
    showModalBottomSheet(
      context: context,
      builder: (_) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.attach_money),
            title: const Text('Pago en efectivo'),
            onTap: () {
              Navigator.of(context).pop();
              _mostrarPagoEfectivo();
            },
          ),
          ListTile(
            leading: const Icon(Icons.account_balance),
            title: const Text('Transferencia'),
            onTap: () {
              Navigator.of(context).pop();
              _mostrarTransferencia();
            },
          ),
          ListTile(
            leading: const Icon(Icons.money_off_csred),
            title: const Text('Fiado'),
            onTap: () {
              Navigator.of(context).pop();
              _mostrarFiado();
            },
          ),
        ],
      ),
    );
  }

  void _mostrarPagoEfectivo() {
    final TextEditingController pagadoController = TextEditingController();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Pago en efectivo'),
        content: TextField(
          controller: pagadoController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: 'Monto pagado'),
        ),
        actions: [
          TextButton(
            onPressed: () {
              final pagado = double.tryParse(pagadoController.text) ?? 0;
              final cambio = pagado - _totalVenta;
              Navigator.of(context).pop();
              _mostrarResumenVenta('Efectivo', pagado, cambio: cambio);
            },
            child: const Text('Aceptar'),
          ),
        ],
      ),
    );
  }

  void _mostrarTransferencia() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Transferencia'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Banco: Banamex'),
            Text('CLABE: 123456789012345678'),
            Text('Cuenta: 1234567890'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              _mostrarResumenVenta('Transferencia', _totalVenta);
            },
            child: const Text('Confirmar'),
          ),
        ],
      ),
    );
  }

  void _mostrarFiado() {
    final TextEditingController anticipoController = TextEditingController();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Venta fiada'),
        content: TextField(
          controller: anticipoController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: 'Anticipo recibido'),
        ),
        actions: [
          TextButton(
            onPressed: () {
              final anticipo = double.tryParse(anticipoController.text) ?? 0;
              Navigator.of(context).pop();
              _mostrarResumenVenta('Fiado', anticipo);
            },
            child: const Text('Aceptar'),
          ),
        ],
      ),
    );
  }

  void _mostrarResumenVenta(String metodoPago, double pagado, {double cambio = 0}) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Resumen de venta'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Método: $metodoPago'),
            Text('Total: \$${_totalVenta.toStringAsFixed(2)}'),
            Text('Pagado: \$${pagado.toStringAsFixed(2)}'),
            if (cambio > 0) Text('Cambio: \$${cambio.toStringAsFixed(2)}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              // Aquí se podría generar el PDF con los datos
              Navigator.of(context).pop();
            },
            child: const Text('Finalizar'),
          ),
        ],
      ),
    );
  }

  double get _totalVenta {
    return _ventaItems.fold(0.0, (sum, item) => sum + item['total']);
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
        title: const Text('Venta'),
        actions: [
          IconButton(
            onPressed: _mostrarFormularioAgregarProducto,
            icon: const Icon(Icons.add),
          )
        ],
      ),
      body: _ventaItems.isEmpty
          ? const Center(child: Text('No hay productos en la venta.'))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: _ventaItems.length,
                    itemBuilder: (context, index) {
                      final item = _ventaItems[index];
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
                    'Total: \$${_totalVenta.toStringAsFixed(2)}',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _mostrarOpcionesDePago,
        icon: const Icon(Icons.payment),
        label: const Text('Pagar'),
      ),
    );
  }
}
