// lib/app/app.dart
import 'package:flutter/material.dart';

// Importa tu tema
import '../app/theme/app_theme.dart';

// Importa pantallas
import '../features/clientes/screens/clientes_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mi App Cotizador',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/',
      routes: {
        '/': (_) => const HomeScreen(),
        '/clientes': (_) => const ClientesScreen(),
        // Aquí agregaremos más pantallas después:
        // '/productos': (_) => const ProductosScreen(),
        // '/cotizaciones': (_) => const CotizacionesScreen(),
        // '/ventas': (_) => const VentasScreen(),
        // '/pedidos': (_) => const PedidosScreen(),
        // '/historial': (_) => const HistorialScreen(),
        // '/configuracion': (_) => const ConfiguracionScreen(),
      },
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Menú Principal',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          crossAxisCount: 2, // Dos columnas
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: [
            _MenuCard(
              icon: Icons.receipt_long,
              title: 'Cotizaciones',
              onTap: () {
                // Navigator.pushNamed(context, '/cotizaciones');
              },
            ),
            _MenuCard(
              icon: Icons.shopping_cart,
              title: 'Ventas',
              onTap: () {
                // Navigator.pushNamed(context, '/ventas');
              },
            ),
            _MenuCard(
              icon: Icons.people,
              title: 'Clientes',
              onTap: () {
                Navigator.pushNamed(context, '/clientes');
              },
            ),
            _MenuCard(
              icon: Icons.inventory,
              title: 'Productos',
              onTap: () {
                // Navigator.pushNamed(context, '/productos');
              },
            ),
            _MenuCard(
              icon: Icons.assignment,
              title: 'Pedidos',
              onTap: () {
                // Navigator.pushNamed(context, '/pedidos');
              },
            ),
            _MenuCard(
              icon: Icons.bar_chart,
              title: 'Análisis Ventas',
              onTap: () {
                // Aquí iría la navegación a análisis de ventas
              },
            ),
            _MenuCard(
              icon: Icons.settings,
              title: 'Configuración',
              onTap: () {
                // Navigator.pushNamed(context, '/configuracion');
              },
            ),
            _MenuCard(
              icon: Icons.history,
              title: 'Historial',
              onTap: () {
                // Navigator.pushNamed(context, '/historial');
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// Widget reutilizable para cada tarjeta del menú
class _MenuCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _MenuCard({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.blue.shade50,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 6,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 48, color: Colors.blue),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
