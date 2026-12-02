import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas/controller/transaksi_controller.dart';
import 'package:pas/model/keranjang_item.dart';
import 'package:pas/utils/format_rupiah.dart';

// Halaman keranjang: daftar makanan yang dipilih dan rincian pembayaran.

class TransaksiPage extends StatelessWidget {
  TransaksiPage({super.key});

  final controller = Get.find<TransaksiController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Keranjang")),
      body: Obx(() {
        if (controller.items.isEmpty) {
          return const Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.shopping_cart_outlined, size: 80, color: Colors.grey),
                SizedBox(height: 12),
                Text("Keranjang masih kosong",
                    style: TextStyle(fontSize: 16, color: Colors.grey)),
              ],
            ),
          );
        }

        return Column(
          children: [
            // daftar item keranjang
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: controller.items.length,
                itemBuilder: (context, index) =>
                    itemKeranjang(controller.items[index]),
              ),
            ),

            // rincian pembayaran
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                boxShadow: const [
                  BoxShadow(blurRadius: 8, color: Colors.black12),
                ],
              ),
              child: SafeArea(
                top: false,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Rincian Pembayaran",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    rincian(),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () => konfirmasi(context),
                        style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14)),
                        child: const Text("Bayar",
                            style: TextStyle(fontSize: 16)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      }),
    );
  }

  // satu baris makanan di keranjang
  Widget itemKeranjang(KeranjangItem item) {
    final makanan = item.makanan;
    return Card(
      elevation: 3,
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                makanan.gambar,
                width: 70,
                height: 70,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.fastfood, size: 50),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(makanan.namaMakanan,
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 2),
                  Text(makanan.hargamakanan,
                      style: const TextStyle(color: Colors.green)),
                  Obx(
                    () => Row(
                      children: [
                        IconButton(
                          visualDensity: VisualDensity.compact,
                          onPressed: () => controller.kurang(item),
                          icon: const Icon(Icons.remove_circle_outline),
                        ),
                        Text('${item.jumlah.value}',
                            style: const TextStyle(fontSize: 16)),
                        IconButton(
                          visualDensity: VisualDensity.compact,
                          onPressed: () => controller.tambah(item),
                          icon: const Icon(Icons.add_circle_outline),
                        ),
                        const Spacer(),
                        Text(formatRupiah(item.totalHarga),
                            style: const TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: () => controller.hapus(item),
              icon: const Icon(Icons.delete_outline, color: Colors.red),
            ),
          ],
        ),
      ),
    );
  }

  // subtotal, PPN, diskon, total
  Widget rincian() {
    return Column(
      children: [
        baris("Subtotal", formatRupiah(controller.subtotal)),
        const SizedBox(height: 8),
        baris("Diskon (20%)", "- ${formatRupiah(controller.diskon)}",
            warna: Colors.red),
        const SizedBox(height: 8),
        baris("Setelah Diskon", formatRupiah(controller.setelahDiskon)),
        const SizedBox(height: 8),
        baris("PPN (5%)", formatRupiah(controller.ppn)),
        const Divider(height: 24),
        baris("Total Bayar", formatRupiah(controller.total), besar: true),
      ],
    );
  }

  Widget baris(String label, String nilai,
      {bool besar = false, Color? warna}) {
    final gaya = TextStyle(
      fontSize: besar ? 18 : 15,
      fontWeight: besar ? FontWeight.bold : FontWeight.normal,
      color: besar ? Colors.green : warna,
    );
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: besar ? gaya.copyWith(color: null) : gaya),
        Text(nilai, style: gaya),
      ],
    );
  }

  // konfirmasi setelah tombol Bayar ditekan
  void konfirmasi(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Konfirmasi Pembayaran"),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final item in controller.items)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: baris(
                      "${item.makanan.namaMakanan} x ${item.jumlah.value}",
                      formatRupiah(item.totalHarga),
                    ),
                  ),
                const Divider(height: 24),
                rincian(),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Tutup"),
            ),
          ],
        );
      },
    );
  }
}
