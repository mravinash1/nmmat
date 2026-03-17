import 'package:flutter/material.dart';

void showResult(BuildContext context, bool success) {
  showDialog(
    context: context,
    builder: (_) => AlertDialog(
      title: Text(success ? "Success" : "Failed"),
      content: Text(success
          ? "Order placed successfully!"
          : "Failed to place the order. Try again."),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text("OK"))
      ],
    ),
  );
}
