import 'package:get/get.dart';
import 'package:pas/model/makanan_model.dart';

// keranjang: makanan + jumlahnya.
class KeranjangItem {
  final MakananModel makanan;
  final RxInt jumlah;

  KeranjangItem({required this.makanan, int jumlah = 1}) : jumlah = jumlah.obs;

  int get totalHarga => makanan.hargaAngka * jumlah.value;
}
