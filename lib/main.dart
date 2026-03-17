import 'package:flutter/material.dart';
import 'package:nmmart/core/dio_client.dart';
import 'package:nmmart/providers/auth_provider.dart';
import 'package:nmmart/providers/cart_provider.dart';
import 'package:nmmart/providers/item_provider.dart';
import 'package:nmmart/screens/splash_screen.dart';
import 'package:provider/provider.dart';

void main() {
  DioClient();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => ItemProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()), 
        ChangeNotifierProvider(create: (_) => AuthProvider(),),
  


      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: SplashScreen(),
      ),
    ),
  );
}
