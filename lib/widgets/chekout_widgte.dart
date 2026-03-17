import 'package:flutter/material.dart';
import 'package:nmmart/providers/cart_provider.dart';
import 'package:nmmart/widgets/customer_info.dart';
import 'package:nmmart/widgets/result_dailok.dart';

class CheckoutWidget extends StatelessWidget {
  final CartProvider cart;
  CheckoutWidget({required this.cart});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, -5),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Items (${cart.itemCount})", style: TextStyle(fontSize: 16)),
              Text(
                "₹${cart.totalAmount.toStringAsFixed(0)}",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Delivery Charge",
                style: TextStyle(color: Colors.grey[600]),
              ),
              Text(
                "Free",
                style: TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Divider(height: 30, thickness: 1),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Total Amount",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              Text(
                "₹${cart.totalAmount.toStringAsFixed(0)}",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.green[700],
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              onPressed: () async {
                final customerInfo = await askCustomerInfo(context);
                if (customerInfo == null) return;

                showModalBottomSheet(
                  context: context,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(20),
                    ),
                  ),
                  builder: (_) {
                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ListTile(
                          leading: Icon(Icons.money, color: Colors.green),
                          title: Text("Cash"),
                          onTap: () async {
                            Navigator.pop(context);
                            final success = await cart.placeOrder(
                              paymentCode: 3,
                              customerName: customerInfo["name"]!,
                              customerMobile: customerInfo["mobile"]!,
                              customerAddress: customerInfo["address"]!,
                            );
                            showResult(context, success);
                          },
                        ),
                        ListTile(
                          leading: Icon(Icons.qr_code, color: Colors.blue),
                          title: Text("UPI"),
                          onTap: () async {
                            Navigator.pop(context);
                            final success = await cart.placeOrder(
                              paymentCode: 4,
                              customerName: customerInfo["name"]!,
                              customerMobile: customerInfo["mobile"]!,
                              customerAddress: customerInfo["address"]!,
                            );
                            showResult(context, success);
                          },
                        ),
                      ],
                    );
                  },
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 4,
              ),
              child: Text(
                "Place Order",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
