import 'package:get/get.dart';
import 'package:pas/model/keranjang_item.dart';
import 'package:pas/model/makanan_model.dart';

class TransaksiController extends GetxController {
  static const double tarifPpn = 0.05; 
  static const double tarifDiskon = 0.20; 

  final items = <KeranjangItem>[].obs;

  void tambahKeKeranjang(MakananModel makanan) {
    final index = items.indexWhere(
      (item) => item.makanan.namaMakanan == makanan.namaMakanan,
    );
    if (index >= 0) {
      items[index].jumlah.value++;
    } else {
      items.add(KeranjangItem(makanan: makanan));
    }
  }

  void tambah(KeranjangItem item) {
    item.jumlah.value++;
  }

  void kurang(KeranjangItem item) {
    if (item.jumlah.value > 1) {
      item.jumlah.value--;
    }
  }

  void hapus(KeranjangItem item) {
    items.remove(item);
  }

  void kosongkan() {
    items.clear();
  }
  
  int get jumlahBarang =>
      items.fold(0, (total, item) => total + item.jumlah.value);

  // Subtotal = total semua 
  int get subtotal =>
      items.fold(0, (total, item) => total + item.totalHarga);

  double get diskon => subtotal * tarifDiskon;

  double get setelahDiskon => subtotal - diskon;

  double get ppn => subtotal * tarifPpn;

  double get total => setelahDiskon + ppn;
}
