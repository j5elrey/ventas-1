import 'package:flutter/material.dart';

Future<bool?> showConfirmationDialog({
  required BuildContext context,
  required String title,
  required String message,
  String confirmText = "Confirmar",
  String cancelText = "Cancelar",
}) {
  return showDialog<bool>(
    context: context,
    barrierDismissible: false, // Evita cerrar tocando afuera
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text(title),
        content: Text(message),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        actions: <Widget>[
          TextButton(
            child: Text(cancelText),
            onPressed: () {
              Navigator.of(context).pop(false); // Usuario cancela
            },
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: Text(confirmText),
            onPressed: () {
              Navigator.of(context).pop(true); // Usuario confirma
            },
          ),
        ],
      );
    },
  );
}
