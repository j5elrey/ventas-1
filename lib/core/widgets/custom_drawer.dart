import 'package:flutter/material.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(
              color: Colors.blue,
            ),
            child: Text(
              'Menú Principal',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
              ),
            ),
          ),
          _buildDrawerItem(
            icon: Icons.home,
            text: 'Inicio',
            onTap: () => Navigator.pushNamed(context, '/home'),
          ),
          _buildDrawerItem(
            icon: Icons.people,
            text: 'Clientes',
            onTap: () => Navigator.pushNamed(context, '/clientes'),
          ),
          _buildDrawerItem(
            icon: Icons.shopping_bag,
            text: 'Productos',
            onTap: () => Navigator.pushNamed(context, '/productos'),
          ),
          _buildDrawerItem(
            icon: Icons.description,
            text: 'Cotizaciones',
            onTap: () => Navigator.pushNamed(context, '/cotizaciones'),
          ),
          _buildDrawerItem(
            icon: Icons.sell,
            text: 'Ventas',
            onTap: () => Navigator.pushNamed(context, '/ventas'),
          ),
          _buildDrawerItem(
            icon: Icons.history,
            text: 'Historial',
            onTap: () => Navigator.pushNamed(context, '/historial'),
          ),
          _buildDrawerItem(
            icon: Icons.list_alt,
            text: 'Pedidos',
            onTap: () => Navigator.pushNamed(context, '/pedidos'),
          ),
          _buildDrawerItem(
            icon: Icons.settings,
            text: 'Configuración',
            onTap: () => Navigator.pushNamed(context, '/configuracion'),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem({
    required IconData icon,
    required String text,
    required GestureTapCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon),
      title: Text(text),
      onTap: onTap,
    );
  }
}
