import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas/components/ikon_keranjang.dart';
import 'package:pas/controller/transaksi_controller.dart';
import 'package:pas/model/makanan_model.dart';
import 'package:pas/routes.dart';

class DetailMakananPage extends StatelessWidget {
  const DetailMakananPage({super.key});

  @override
  Widget build(BuildContext context) {

    // Menerima data makanan yang dikirim lewat Get.to()
    final MakananModel makanan = Get.arguments;
    final keranjang = Get.find<TransaksiController>();

    return Scaffold(
      appBar: AppBar(
        title: Text(makanan.namaMakanan),
        actions: const [IkonKeranjang()],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gambar Makanan
            Image.network(
              makanan.gambar,
              width: double.infinity,
              height: 220,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                height: 220,
                color: Colors.grey[300],
                child: const Icon(Icons.fastfood, size: 80, color: Colors.grey),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Nama 
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          makanan.namaMakanan,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Text(
                        makanan.hargamakanan,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Rating 
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 22),
                      const SizedBox(width: 4),
                      Text(
                        '${makanan.rating}',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 24),

                  // Deskripsi 
                  const Text(
                    "Deskripsi Makanan",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    makanan.desc,
                    style: TextStyle(fontSize: 14, color: Colors.grey[800]),
                  ),
                  const Divider(height: 24),

                  // Review
                  const Text(
                    "Ulasan Pembeli",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '"${makanan.review}"',
                      style: const TextStyle(
                        fontStyle: FontStyle.italic,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // tombol tambah ke keranjang 
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () {
                        keranjang.tambahKeKeranjang(makanan);
                        Get.snackbar(
                          "Berhasil",
                          "${makanan.namaMakanan} ditambahkan ke keranjang",
                          snackPosition: SnackPosition.BOTTOM,
                        );
                      },
                      icon: const Icon(Icons.add_shopping_cart),
                      label: const Text("Tambah ke Keranjang"),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),

                  // tombol beli langsung: masuk keranjang lalu buka keranjang
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        keranjang.tambahKeKeranjang(makanan);
                        Get.toNamed(Routes.transaksi);
                      },
                      icon: const Icon(Icons.shopping_cart),
                      label: const Text("Beli Sekarang"),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}