// import 'package:shared_preferences/shared_preferences.dart';

// class ShopHelper {
//   static const String keyShopId = "shop_id";

//   /// Save shopId in storage

//   static Future<void> saveShopId(int id) async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     await prefs.setInt(keyShopId, id);
//   }

//   /// Read shopId anywhere

//   static Future<int?> getShopId() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     return prefs.getInt(keyShopId);
//   }

//   /// Clear shopId (Logout)
//   static Future<void> clear() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     await prefs.remove(keyShopId);
//   }
// }
