import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // Widget para crear las tarjetas del panel
  Widget buildCard({
    required IconData icon,
    required String title,
    required String description,
    required String buttonText,
    required Color buttonColor,
    required VoidCallback onPressed,
  }) {
    return Card(
      elevation: 4,
      color: Colors.white,
      shadowColor: Colors.black26,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      margin: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Encabezado con icono y título
            Row(
              children: [
                Icon(icon, color: buttonColor, size: 30),
                const SizedBox(width: 10),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            // Descripción
            Text(
              description,
              style: const TextStyle(fontSize: 15, color: Colors.black54),
            ),
            const SizedBox(height: 18),
            // Botón con animación
            SizedBox(
              width: double.infinity,
              child: GestureDetector(
                onTapDown: (_) {},
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  curve: Curves.easeInOut,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: buttonColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      elevation: 3,
                    ),
                    onPressed: onPressed,
                    child: Text(
                      buttonText,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200], // Fondo gris claro
      appBar: AppBar(
        title: const Text("Panel Principal"),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        elevation: 2,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Texto introductorio
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                "Bienvenido a Construye & Vende 👷‍♂️. "
                "Elige una opción para comenzar:",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
            ),

            // Tarjeta de Cotización
            buildCard(
              icon: Icons.add_box_outlined,
              title: "Crear Cotización",
              description:
                  "Genera una nueva cotización detallada para un cliente.",
              buttonText: "Ir a Crear Cotización",
              buttonColor: Colors.indigo,
              onPressed: () {
                // Navegar a pantalla de cotización
              },
            ),

            // Tarjeta de Venta Directa
            buildCard(
              icon: Icons.shopping_cart_outlined,
              title: "Venta Directa",
              description:
                  "Registra una venta rápida sin necesidad de una cotización previa.",
              buttonText: "Ir a Registrar Venta",
              buttonColor: Colors.orange,
              onPressed: () {
                // Navegar a pantalla de venta
              },
            ),

            // Tarjeta de Historial de Cotizaciones
            buildCard(
              icon: Icons.description_outlined,
              title: "Ver Cotizaciones",
              description:
                  "Consulta y gestiona el historial de todas tus cotizaciones.",
              buttonText: "Ver Historial",
              buttonColor: Colors.grey,
              onPressed: () {
                // Navegar a historial de cotizaciones
              },
            ),
          ],
        ),
      ),
    );
  }
}
