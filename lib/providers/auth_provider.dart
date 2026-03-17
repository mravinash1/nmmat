import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:nmmart/models/order_history/bill_details.model.dart';
import 'package:nmmart/models/order_history/order_history_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/app_config.dart';
import '../models/customer_model.dart';

  class AuthProvider extends ChangeNotifier {
  CustomerModel? _customer;
  bool _loading = false;

  CustomerModel? get customer => _customer;
  bool get isLoggedIn => _customer != null;
  bool get loading => _loading;
  List<OrderHistoryModel> _orders = [];
  List<OrderHistoryModel> get orders => _orders;
  List<BillDetailsModel> _billItems = [];
  List<BillDetailsModel> get billItems => _billItems;



  final Dio _dio = Dio(BaseOptions(
    baseUrl: AppConfig.baseUrl,
  ));

  /// 🔹 LOGIN
  Future<bool> login(String mobile) async {
    try {
      _loading = true;
      notifyListeners();

      final response = await _dio.post(
        "api/customers/Login",
        data: {
          "mobileNo": mobile,
          "shopId": int.parse(AppConfig.shopId),
        },
      );

      _customer = CustomerModel.fromJson(response.data);

      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt("customerId", _customer!.id);

      _loading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _loading = false;
      notifyListeners();
      return false;
    }
  }

  /// 🔹 SIGNUP
  Future<bool> signup({
    required String name,
    required String mobile,
    required String email,
    required String address,
  }) async {
    try {
      _loading = true;
      notifyListeners();

      final response = await _dio.post(
        "api/customers",
        data: {
          "customerName": name,
          "mobileNo": mobile,
          "shopId": int.parse(AppConfig.shopId),
          "email": email,
          "address": address,
        },
      );

      _customer = CustomerModel.fromJson(response.data);

      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt("customerId", _customer!.id);

      _loading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _loading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    _customer = null;
    notifyListeners();
  }


  Future<void> fetchOrderHistory() async {
  if (_customer == null) {
    _loading = false;
    notifyListeners();
    return;
  }

  try {
    _loading = true;
    notifyListeners();

    final response = await _dio.get(
      "${AppConfig.shopId}/OrderHistory/${_customer!.mobileNo}",
    );

    final List data = response.data;

    _orders = data.map((e) => OrderHistoryModel.fromJson(e)).toList();



  } catch (e) {
    print("Order history error: $e");
  } finally {
    _loading = false;
    notifyListeners();
  }
}


  Future<void> fetchBillDetails(int shopVno) async {
  try {
    _loading = true;
    notifyListeners();

    final response = await _dio.get(
      "RestbillviewOneUnit/${AppConfig.shopId}/$shopVno",
    );

    final List data = response.data;

    _billItems = data  .map((e) => BillDetailsModel.fromJson(e)).toList();  

  } catch (e) {
    print("Bill details error: $e");
  } finally {
    _loading = false;
    notifyListeners();
  }
}
  
}




