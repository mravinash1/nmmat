import 'package:flutter/foundation.dart';
import 'package:nmmart/core/app_config.dart';
import 'package:nmmart/models/item_model.dart';
import 'package:nmmart/core/dio_client.dart';

class CartItem {
  final Itemmodel item;
  int quantity;

  CartItem({required this.item, this.quantity = 1});
}

String _formatTime12Hour(DateTime dateTime) {
  final hour = dateTime.hour;
  final minute = dateTime.minute.toString().padLeft(2, '0');

  String period = 'AM';
  int displayHour = hour;

  if (hour >= 12) {
    period = 'PM';
    if (hour > 12) displayHour = hour - 12;
  }

  if (displayHour == 0) displayHour = 12;

  final formattedHour = displayHour.toString().padLeft(2, '0');
  return '$formattedHour:$minute $period';
}

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);

  double get totalAmount => _items.fold(
    0.0,
    (sum, cartItem) =>
        sum + ((cartItem.item.onlinerate).toDouble() * cartItem.quantity),
  );

  void addItem(Itemmodel item) {
    final index = _items.indexWhere((e) => e.item.id == item.id);
    if (index >= 0) {
      _items[index].quantity++;
    } else {
      _items.add(CartItem(item: item));
    }
    notifyListeners();
  }


  

  void removeItem(Itemmodel item) {
    final index = _items.indexWhere((e) => e.item.id == item.id);
    if (index >= 0) {
      if (_items[index].quantity > 1) {
        _items[index].quantity--;
      } else {
        _items.removeAt(index);
      }
      notifyListeners();
    }
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }

  List<Map<String, dynamic>> buildKotPayload({
    required int shopId,
    required int paymentCode,
    String username = "Admin",
    String customerName = "",
    String customerMobile = "",
    String customerAddress = "",
  }) {
    final int billTotal = totalAmount.round();
    final String timeOtp = DateTime.now().millisecondsSinceEpoch.toString();
    final String entryTime = _formatTime12Hour(DateTime.now());

    return List.generate(_items.length, (index) {
      final cartItem = _items[index];
      final item = cartItem.item;

      final double rate = (item.onlinerate != null && item.onlinerate! > 0)
          ? item.onlinerate!.toDouble()
          : item.mrp.toDouble();

      final int itemTotal = (rate * cartItem.quantity).round();

      return {
        "timeotp": timeOtp,
        "kottype": 0,
        "bltype": 0,
        "entrytime": entryTime,
        "rawcode": item.id,
        "itname": item.itname,
        "barcode": item.barcode,
        "qty": cartItem.quantity.toStringAsFixed(3),
        "rate": rate.round(),
        "ittotal": itemTotal,
        "taxableamt": itemTotal,
        "custname": customerName,
        "custmob": customerMobile,
        "custadd1": customerAddress,
        "custgstno": "",
        "shopid": shopId,
        "username": username,
        "pay1code": index == 0 ? paymentCode : 0,
        "pay1amt": index == 0 ? billTotal : 0,
        "totblamt": index == 0 ? billTotal : 0,
        "totordamt": index == 0 ? billTotal : 0,
      };
    });
  }

  Future<bool> placeOrder({
    required int paymentCode,
    String customerName = "",
    String customerMobile = "",
    String customerAddress = "",
  }) async {
    final payload = buildKotPayload(
      shopId: int.parse(AppConfig.shopId),
      paymentCode: paymentCode,
      customerName: customerName,
      customerMobile: customerMobile,
      customerAddress: customerAddress,
    );

    try {
      final response = await DioClient.dio.post("KotBill", data: payload);
      if (response.statusCode == 200 || response.statusCode == 201) {
        clear();
        return true;
      }
      return false;
    } catch (e) {
      debugPrint("Order placement failed: $e");
      return false;
    }
  }

// void reorderFromBill({
//   required List<dynamic> billItems,
//   required List<Itemmodel> allItems,
// }) {
//   _items.clear();

//   for (var billItem in billItems) {
//     Itemmodel? matchedItem;

//     ///  Try matching by ID first
//     try {
//       matchedItem = allItems.firstWhere(
//         (item) => item.id == billItem.itemId,
//       );
//     } catch (_) {}

//     /// If not found, try matching by name
//     if (matchedItem == null) {
//       try {
//         matchedItem = allItems.firstWhere(
//           (item) =>
//               item.itname.toLowerCase().trim() ==
//               billItem.itemName.toLowerCase().trim(),
//         );
//       } catch (_) {}
//     }

//     /// 🔹 If found, add to cart
//     if (matchedItem != null) {
//       _items.add(
//         CartItem(
//           item: matchedItem,
//           quantity: billItem.qty.toInt(),
//         ),
//       );
//     } else {
//       debugPrint(
//           " Item still not found: ${billItem.itemName}");
//     }
//   }

//   notifyListeners();
// }


void reorderFromBill({
  required List<dynamic> billItems,
  required List<Itemmodel> allItems,
}) {
  _items.clear();

  for (var billItem in billItems) {
    Itemmodel? matchedItem;

    /// Try matching by name only (since ID might not be available)
    try {
      matchedItem = allItems.firstWhere(
        (item) => item.itname.toLowerCase().trim() ==
                  billItem.itemName.toLowerCase().trim(),
      );
    } catch (_) {
      debugPrint("Item not found by name: ${billItem.itemName}");
    }

    /// If found, add to cart
    if (matchedItem != null) {
      _items.add(
        CartItem(
          item: matchedItem,
          quantity: billItem.qty.toInt(),
        ),
      );
    } else {
      debugPrint("Item still not found: ${billItem.itemName}");
    }
  }

  notifyListeners();
}






  
}
