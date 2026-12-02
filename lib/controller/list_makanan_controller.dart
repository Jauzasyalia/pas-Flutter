import 'package:get/get.dart';
import 'package:pas/model/makanan_model.dart';

class ListmakananController extends GetxController {
  RxList<MakananModel> listMakanan = <MakananModel>[

    MakananModel(
      namaMakanan: 'Nasi Goreng Spesial',
      hargamakanan: 'Rp 23.000',
      gambar:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRFMAzIr_-_PqmQJ81wFaxi4ypFK5x36roung5Mq3yl5Q&s',
      desc:
          'Nasi goreng bumbu rempah dengan telur mata sapi, ayam suwir, dan kerupuk.',
      rating: 4.8,
      review: 'Bumbunya meresap dan porsinya pas!',
    ),

    MakananModel(
      namaMakanan: 'Ayam Bakar Madu',
      hargamakanan: 'Rp 25.000',
      gambar:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRKVlHAFIgTNsK4mZRY7fuvhy5gox79dGBmVKY_NoZliQ&s=10',
      desc:
          'Ayam bakar olesan madu murni lengkap dengan sambal terasi dan lalapan.',
      rating: 4.7,
      review: 'Manis madunya pas, sambal terasinya mantap.',
    ),

    MakananModel(
      namaMakanan: 'Mie Ayam Bakso',
      hargamakanan: 'Rp 18.000',
      gambar:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRA53digFRyKKS7W7RzpvkZ3AW5Okaeu7JoJPJh9H0P1g&s=10',
      desc:
          'Mie kenyal dengan topping ayam kecap, sawi hijau, dan 2 butir bakso sapi.',
      rating: 4.7,
      review: 'Mienya kenyal, baksonya besar dan gurih.',
    ),

    MakananModel(
      namaMakanan: 'Es Teh Manis Jumbo',
      hargamakanan: 'Rp 7.000',
      gambar:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT1cajfdVmpA3z7RODWi5iQJqQMSBDNiHCIv44qTGRvJA&s=10',
      desc:
          'Minuman teh melati segar dengan gula asli dan es batu kristal.',
      rating: 4.5,
      review: 'Segar banget, porsinya jumbo!',
    ),

    MakananModel(
      namaMakanan: 'Es Jeruk Manis',
      hargamakanan: 'Rp 10.000',
      gambar:
          'https://ayo-ma.com/wp-content/uploads/2022/09/es-jeruk-siam.jpg',
      desc:
          'Perasan jeruk segar dengan gula asli dan es batu, rasanya manis dan menyegarkan.',
      rating: 4.7,
      review: 'Jeruknya asli, seger banget diminum siang hari!',
    ),

    MakananModel(
      namaMakanan: 'Soto Ayam',
      hargamakanan: 'Rp 15.000',
      gambar: 'https://tse4.mm.bing.net/th/id/OIP.k5ksubsIsTPTtoaGvOWooQHaE7?r=0&pid=Api&h=220&P=0',
      desc: 'Soto ayam kuah kuning gurih dengan irisan daging ayam segar, tauge, dan telur.',
      rating: 4.8,
      review: 'Kuahnya berkaldu banget, porsinya pas dan mengenyangkan!',
    ),

    MakananModel(
      namaMakanan: 'Sate Ayam',
      hargamakanan: 'Rp 14.000',
      gambar: 'https://tse4.mm.bing.net/th/id/OIP.eFq7Aw4SFhcfiOSpmU_8IwHaE8?r=0&pid=Api&h=220&P=0',
      desc: 'Sate ayam empuk dipanggang dengan bumbu kacang lezat dan kecap manis.',
      rating: 4.6,
      review: 'Bumbu kacangnya melimpah, dagingnya tebal!',
    ),

    MakananModel(
      namaMakanan: 'Lentog',
      hargamakanan: 'Rp 11.000',
      gambar: 'https://tse3.mm.bing.net/th/id/OIP.oZFYB736m7DzpSNnVGINOwHaE9?r=0&pid=Api&h=220&P=0',
      desc: 'Makanan khas Kudus berisi lontong, lodeh tahu tempe, dan gulai nangka muda.',
      rating: 4.9,
      review: 'Rasanya otentik banget khas Kudus!',
    ),

    MakananModel(
      namaMakanan: 'Ayam Bakar',
      hargamakanan: 'Rp 20.000',
      gambar: 'https://tse1.mm.bing.net/th/id/OIP.tSqriMyic9GNd_nuO3L9IwHaE8?r=0&pid=Api&h=220&P=0',
      desc: 'Ayam bakar bumbu rempah manis gurih disajikan lengkap dengan sambal dan lalapan.',
      rating: 4.7,
      review: 'Ayamnya beneran meresap sampai ke tulang.',
    ),
    
    MakananModel(
      namaMakanan: 'Kwettiau Goreng Seafood',
      hargamakanan: 'Rp 25.000',
      gambar: 'https://tse4.mm.bing.net/th/id/OIP.SiVquwg9nVDg7-eM2zNMxwHaEK?r=0&pid=Api&h=220&P=0',
      desc: 'Sajian mi beras pipih dan lebar yang dimasak bersama aneka hasil laut seperti udang, cumi, dan bakso ikan. Ditumis dengan bumbu bawang putih, kecap asin, kecap manis, serta minyak wijen yang memberikan aroma gurih khas wajan panas (wok hei). Biasanya dilengkapi orak-arik telur, tauge, dan sawi hijau yang renyah.',
      rating: 4.7,
      review: 'Seafoodnya fresh dan bumbunya mantap.',
    ),

  ].obs; // fungsi buat geser sama ngasih tau ui klo ada yg di hps
}
