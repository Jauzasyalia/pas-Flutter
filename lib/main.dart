import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas/controller/transaksi_controller.dart';
import 'package:pas/routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'PAS',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
      ),

      initialBinding: BindingsBuilder(() {
        Get.put(TransaksiController(), permanent: true);
      }), // buat sistem keranjang permanen
      
      initialRoute: Routes.login,
      getPages: Routes.myPages,
    );
  }
}
