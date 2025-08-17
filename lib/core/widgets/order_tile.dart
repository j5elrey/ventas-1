import 'package:flutter/material.dart';

class OrderTile extends StatelessWidget {
  final String orderNumber;
  final String customerName;
  final String status;
  final VoidCallback onView;

  const OrderTile({
    super.key,
    required this.orderNumber,
    required this.customerName,
    required this.status,
    required this.onView,
  });

  Color _getStatusColor() {
    switch (status.toLowerCase()) {
      case "pendiente":
        return Colors.orange;
      case "entregado":
        return Colors.green;
      case "cancelado":
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: _getStatusColor(),
        child: const Icon(Icons.receipt, color: Colors.white),
      ),
      title: Text("Pedido #$orderNumber"),
      subtitle: Text("Cliente: $customerName"),
      trailing: IconButton(
        icon: const Icon(Icons.arrow_forward),
        onPressed: onView,
      ),
    );
  }
}
