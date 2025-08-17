// lib/main.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Providers
import 'core/services/client_provider.dart';
import 'core/services/product_provider.dart';

// Screens
import 'features/clientes/screens/clientes_screen.dart';
import 'features/productos/screens/productos_screen.dart';
import 'features/cotizaciones/screens/cotizaciones_screen.dart';
import 'features/pedidos/screens/pedidos_screen.dart';
import 'features/configuracion/screens/configuracion_screen.dart';
import 'features/historial/screens/historial_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ClientProvider()),
        ChangeNotifierProvider(create: (_) => ProductProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gestión Ventas y Cotizaciones',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Widget _buildMenuButton(
      BuildContext context, String title, IconData icon, Widget screen) {
    return ListTile(
      leading: Icon(icon, size: 30),
      title: Text(title, style: const TextStyle(fontSize: 18)),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => screen),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Inicio'),
      ),
      body: ListView(
        children: [
          _buildMenuButton(context, 'Clientes', Icons.people, const ClientesScreen()),
          _buildMenuButton(context, 'Productos', Icons.category, const ProductosScreen()),
          _buildMenuButton(context, 'Cotizaciones', Icons.receipt, const CotizacionScreen()),
          _buildMenuButton(context, 'Ventas', Icons.shopping_cart, const VentasScreen()),
          _buildMenuButton(context, 'Pedidos', Icons.list_alt, const PedidosScreen()),
          _buildMenuButton(context, 'Historial de Cotizaciones', Icons.history, const HistorialScreen()),
          _buildMenuButton(context, 'Configuración', Icons.settings, const ConfiguracionScreen()),
        ],
      ),
    );
  }
}

// ✅ Ahora VentasScreen es un widget válido
class VentasScreen extends StatelessWidget {
  const VentasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ventas'),
      ),
      body: const Center(
        child: Text(
          'Pantalla de Ventas',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
