import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas/controller/transaksi_controller.dart';
import 'package:pas/routes.dart';

/// Ikon keranjang di AppBar
class IkonKeranjang extends StatelessWidget {
  const IkonKeranjang({super.key});

  @override
  Widget build(BuildContext context) {
    final keranjang = Get.find<TransaksiController>();
    return Obx(
      () => IconButton(
        onPressed: () => Get.toNamed(Routes.transaksi),
        icon: Badge(
          isLabelVisible: keranjang.jumlahBarang > 0,
          label: Text('${keranjang.jumlahBarang}'),
          child: const Icon(Icons.shopping_cart),
        ),
      ),
    );
  }
}
