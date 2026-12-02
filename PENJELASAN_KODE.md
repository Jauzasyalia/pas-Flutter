# Penjelasan Kode Aplikasi PAS (Flutter + GetX)

Nama: Jauza Syalia — XI PPLG 1
Aplikasi: daftar menu makanan dengan login, keranjang, diskon, dan PPN.

---

## 1. Gambaran Umum

**Teknologi:** Flutter (bahasa Dart) + **GetX** (state management, routing, snackbar) + paket **http** (memanggil REST API).

**Pola struktur (mirip MVC):**

| Folder | Isi | Tugas |
|---|---|---|
| `model/` | class data | bentuk data (makanan, tim, login, item keranjang) |
| `controller/` | class `GetxController` | logika & data yang berubah (state) |
| `page/` | halaman layar penuh | tampilan (UI) |
| `Menu/` | isi 3 tab (Home, Feat, Profile) | tampilan per tab |
| `components/` | widget kecil dipakai ulang | tombol custom, ikon keranjang |
| `utils/` | fungsi bantu | format angka ke Rupiah |
| `routes.dart` | daftar rute | nama halaman → widget halaman |
| `main.dart` | titik awal | menjalankan aplikasi |

**Alur aplikasi:**

1. Aplikasi dibuka → `main.dart` → halaman **Login** (`/login`).
2. Login ke API `mediadwi.com` (username & password `admin123`) → kalau berhasil pindah ke **Main Menu**.
3. Main Menu punya `BottomNavigationBar` dengan 3 tab: **Home**, **Feat**, **Profile**.
4. **Home**: daftar menu makanan (ListView horizontal). Klik satu menu → **Detail Makanan**.
5. **Detail Makanan**: gambar, harga, rating, deskripsi, ulasan. Tombol *Tambah ke Keranjang* / *Beli Sekarang*.
6. **Keranjang (Transaksi)**: item bisa lebih dari satu, ada tombol +/−/hapus, rincian diskon 20% + PPN 5%, total bayar.
7. **Feat**: daftar klub English Premier League dari REST API (ada `CircularProgressIndicator` saat loading).
8. **Profile**: foto, nama, bio, kelas.

**Konsep GetX yang dipakai (penting dihafal):**

- `.obs` → membuat variabel "reaktif" (bisa diamati).
- `Obx(() => ...)` → widget yang otomatis dibangun ulang kalau variabel `.obs` di dalamnya berubah.
- `Get.put(Controller())` → membuat & mendaftarkan controller. `Get.find<Controller>()` → mengambil controller yang sudah terdaftar.
- `Get.toNamed(rute, arguments: data)` → pindah halaman sambil mengirim data. `Get.arguments` → menerima data itu.
- `Get.offNamed(rute)` → pindah halaman dan **menutup** halaman sebelumnya (login tidak bisa di-back).
- `Get.snackbar(...)` → pesan singkat di layar.

---

## 2. `lib/main.dart` — titik awal aplikasi

| Baris | Penjelasan |
|---|---|
| 1 | Import library Material Design Flutter (widget standar). |
| 2 | Import GetX. |
| 3 | Import `TransaksiController` (controller keranjang) agar bisa didaftarkan di awal. |
| 4 | Import `routes.dart` (daftar rute). |
| 6–8 | `main()` = fungsi pertama yang dijalankan Dart. `runApp(const MyApp())` menjalankan widget `MyApp`. |
| 10–11 | `MyApp` adalah `StatelessWidget` (widget yang tampilannya tidak berubah sendiri). |
| 13–14 | `build()` dipanggil Flutter untuk menggambar widget; mengembalikan widget. |
| 15 | `GetMaterialApp` = pengganti `MaterialApp` supaya fitur GetX (routing, snackbar) jalan. |
| 16 | `title`: nama aplikasi. |
| 17 | Menghilangkan tulisan "DEBUG" di pojok layar. |
| 18–20 | Tema aplikasi; warna dibuat otomatis dari warna dasar `deepOrange`. |
| 21–23 | `initialBinding`: dijalankan sekali saat aplikasi mulai. `Get.put(TransaksiController(), permanent: true)` membuat controller keranjang **permanen** supaya isi keranjang tidak hilang walau pindah halaman. |
| 24 | `initialRoute`: halaman pertama = `Routes.login`. |
| 25 | `getPages`: daftar rute dari `Routes.myPages`. |

---

## 3. `lib/routes.dart` — daftar rute (navigasi)

| Baris | Penjelasan |
|---|---|
| 1–6 | Import GetX dan semua halaman yang punya rute. |
| 8 | Class `Routes` hanya berisi konstanta rute dan daftar halaman. |
| 9–13 | Konstanta nama rute (String), misal `'/login'`. Dengan konstanta, penulisan nama rute tidak salah ketik. |
| 15–16 | `myPages` = daftar `GetPage` yang didaftarkan ke `main.dart`. |
| 17–21 | Tiap `GetPage` menghubungkan **nama rute** ke **halaman**: `/list_makanan` → `ListMakananPage`, `/detail_makanan` → `DetailMakananPage`, `/main_menu` → `MainMenuPage`, `/login` → `LoginPage`, `/transaksi` → `TransaksiPage`. |

---

## 4. `lib/model/login_model.dart` — bentuk data respon login

Dibuat dari JSON API login (bisa pakai generator "quicktype").

| Baris | Penjelasan |
|---|---|
| 1 | Import `dart:convert` untuk `json.decode` / `json.encode`. |
| 3 | `loginModelFromJson`: ubah **teks JSON** → objek `LoginModel`. |
| 5 | `loginModelToJson`: ubah objek → teks JSON. |
| 7 | Class `LoginModel`. |
| 8–10 | Tiga field: `status` (bool, sukses/tidak), `message` (pesan dari server), `token`. `final` = tidak bisa diubah setelah dibuat. |
| 12–16 | Konstruktor; `required` = wajib diisi. |
| 18–22 | `factory LoginModel.fromJson`: membuat objek dari `Map` hasil decode JSON; ambil nilai dari kunci `"status"`, `"message"`, `"token"`. |
| 24–28 | `toJson`: kebalikan, objek → `Map`. |

---

## 5. `lib/controller/login_controller.dart` — logika login

| Baris | Penjelasan |
|---|---|
| 1–5 | Import model login, rute, widget Flutter, GetX, dan `http` (diberi nama `http`). |
| 7 | `LoginController extends GetxController` = class logika yang dikelola GetX. |
| 9–10 | `TextEditingController` untuk membaca isi kolom username & password. |
| 12 | `isLoading` = `false.obs`, reaktif. Dipakai untuk menampilkan loading di tombol. |
| 14 | `loginModel = Rxn<LoginModel>()` = penampung hasil respon (boleh `null` dulu). |
| 16 | `login()` fungsi **async** (menunggu respon internet) — pakai `Future<void>`. |
| 17–19 | **Validasi:** kalau username/password kosong → tampilkan snackbar error, berhenti. |
| 21 | `try` untuk menangkap error (internet mati, dll). |
| 22 | `isLoading = true` → UI menampilkan loading. |
| 23 | Alamat API login: `https://mediadwi.com/api/latihan/login`. |
| 25–28 | `http.post` mengirim `username` dan `password` ke server; `await` menunggu balasan. |
| 30 | Balasan sudah datang → `isLoading = false` (loading hilang). |
| 31 | Cek `statusCode == 200` (permintaan berhasil). |
| 32 | Ubah isi balasan (JSON) menjadi `LoginModel`. |
| 34–36 | Kalau `status == true`: snackbar "berhasil" + `Get.offNamed(Routes.main_menu)` pindah ke menu utama dan menutup halaman login. |
| 37–39 | Kalau `status == false` (username/password salah): snackbar "gagal" dengan pesan dari server. |
| 41–43 | Kalau status code bukan 200: snackbar "Cek Internet anda". |
| 45–49 | `catch`: kalau ada error (mis. tidak ada internet), `isLoading` dimatikan dan error ditampilkan di snackbar + dicetak di konsol. |

---

## 6. `lib/page/login_page.dart` — tampilan login

| Baris | Penjelasan |
|---|---|
| 1–4 | Import tombol custom, controller login, widget Flutter, GetX. |
| 6–7 | `LoginPage` = `StatelessWidget` (state-nya ada di controller). |
| 9 | `Get.put(LoginController())` membuat controller login dan menyimpannya di variabel `controller`. |
| 13 | `Scaffold` = kerangka halaman (appbar + body). |
| 14 | Latar belakang abu gelap `0xFF1E1E1E`. |
| 15–20 | `AppBar` judul "Masuk", transparan, tanpa bayangan, di tengah. |
| 21 | `SingleChildScrollView` supaya halaman bisa di-scroll (saat keyboard muncul tidak overflow). |
| 22 | `padding` kiri-kanan 24, atas-bawah 20. |
| 23–25 | `Column` menyusun widget dari atas ke bawah, melebar penuh (`stretch`). |
| 28–37 | Tombol "Masuk dengan Google" (hiasan, `onPressed` kosong) — putih, sudut membulat 8. |
| 38 | `SizedBox(height: 12)` = jarak vertikal. |
| 40–49 | Tombol "Masuk dengan Apple" (hiasan). |
| 53–62 | `Row` berisi garis `Divider`, tulisan "atau", garis — pemisah. `Expanded` membuat garis memenuhi sisa lebar. |
| 66–71 | Label "Username" lalu kolom isian lewat fungsi `CloneTextfield`, memakai `controller.txtUsername`. |
| 75–80 | Label "Password" lalu kolom isian memakai `controller.txtPassword`. |
| 84–98 | Checkbox "Ingatlah aku" (hiasan; nilainya tetap `true`). |
| 102–112 | `Obx`: kalau `isLoading` true tampil `CircularProgressIndicator`; kalau false tampil `CustomButton` "Masuk" yang memanggil `controller.login()`. |
| 115–123 | Teks tombol "Buat Akun Baru" (hiasan). |
| 126–131 | Teks syarat & ketentuan memakai `Wrap` agar otomatis turun baris. |
| 138–158 | Fungsi `CloneTextfield`: membuat `TextField` yang bergaya sama (warna isi, hint, sudut membulat tanpa garis tepi) supaya tidak menulis berulang. Parameter `obscure` dipakai untuk menyembunyikan teks (default `false`). |

---

## 7. `lib/components/custom_button.dart` — tombol kustom

Widget kecil yang dipakai ulang.

| Baris | Penjelasan |
|---|---|
| 3 | `CustomButton` adalah `StatelessWidget`. |
| 4–6 | Tiga properti: teks tombol, warna latar, dan aksi saat ditekan. |
| 8–13 | Konstruktor; `backgroundColor` punya nilai bawaan `Colors.orange`. |
| 17–29 | `ElevatedButton` dengan warna latar, padding vertikal 14, sudut membulat 8; isinya teks putih tebal ukuran 16. |

---

## 8. `lib/model/makanan_model.dart` — data makanan

| Baris | Penjelasan |
|---|---|
| 1 | Class `MakananModel`. |
| 2–7 | Field: `namaMakanan`, `hargamakanan` (teks "Rp 15.000"), `gambar` (URL), `desc` (deskripsi), `rating` (angka desimal), `review` (ulasan). |
| 9–16 | Konstruktor dengan semua field `required`. |
| 18–20 | Getter `hargaAngka`: mengambil **hanya angka** dari "Rp 15.000" → `15000` (`replaceAll(RegExp(r'[^0-9]'), '')` menghapus semua yang bukan angka; `int.tryParse` mengubah ke angka, kalau gagal hasil 0). Dipakai untuk menghitung total di keranjang. |

---

## 9. `lib/model/keranjang_item.dart` — satu baris isi keranjang

| Baris | Penjelasan |
|---|---|
| 5 | Class `KeranjangItem`. |
| 6 | Menyimpan makanan yang dipilih. |
| 7 | `jumlah` bertipe `RxInt` (angka reaktif) → saat jumlah diubah, tampilan otomatis ikut berubah. |
| 9 | Konstruktor; jumlah awal 1, lalu dijadikan reaktif dengan `.obs`. |
| 12 | Getter `totalHarga` = harga satuan × jumlah. |

---

## 10. `lib/controller/list_makanan_controller.dart` — daftar menu

| Baris | Penjelasan |
|---|---|
| 1–2 | Import GetX dan model makanan. |
| 4 | `ListmakananController extends GetxController`. |
| 5 | `listMakanan` = `RxList<MakananModel>` (daftar reaktif). Kalau item dihapus/ditambah, UI yang memakai `Obx` ikut berubah. |
| 7–105 | Isi daftar: 10 menu (Nasi Goreng Spesial, Ayam Bakar Madu, Mie Ayam Bakso, Es Teh Manis Jumbo, Es Jeruk Manis, Soto Ayam, Sate Ayam, Lentog, Ayam Bakar, Kwettiau Goreng Seafood). Tiap item adalah `MakananModel(...)` berisi nama, harga, URL gambar, deskripsi, rating, ulasan. |
| 107 | `.obs` mengubah daftar menjadi reaktif. |

---

## 11. `lib/controller/transaksi_controller.dart` — logika keranjang & hitung total

Ini file **terpenting** untuk dipresentasikan.

| Baris | Penjelasan |
|---|---|
| 5 | `TransaksiController extends GetxController`. |
| 6 | `tarifPpn = 0.05` → PPN **5%** (5 ÷ 100 = 0,05). |
| 7 | `tarifDiskon = 0.20` → diskon **20%**. |
| 9 | `items` = daftar `KeranjangItem` reaktif (isi keranjang). |
| 11–20 | `tambahKeKeranjang(makanan)`: cari apakah makanan dengan nama sama sudah ada di keranjang (`indexWhere`, baris 12–14). Kalau ada (`index >= 0`, baris 15–16) → jumlahnya +1; kalau belum (baris 17–18) → tambahkan item baru. |
| 22–24 | `tambah(item)`: jumlah +1. |
| 26–30 | `kurang(item)`: jumlah −1, tapi hanya kalau masih > 1 (minimal 1). |
| 32–34 | `hapus(item)`: buang item dari keranjang. |
| 36–38 | `kosongkan()`: hapus semua item. |
| 40–41 | `jumlahBarang`: jumlah seluruh porsi (dipakai untuk angka kecil/badge di ikon keranjang). `fold` menjumlahkan satu per satu. |
| 44–45 | `subtotal`: jumlah semua (harga × jumlah) seluruh item. |
| 47 | `diskon = subtotal × 20%` — diskon dihitung **dulu** dari subtotal. |
| 49 | `setelahDiskon = subtotal − diskon`. |
| 51 | `ppn = subtotal × 5%` — PPN 5% diambil dari **subtotal awal** (bukan setelah diskon), sesuai permintaan guru. |
| 53 | `total = setelahDiskon + ppn` — total yang dibayar. |

**Contoh hitung (subtotal Rp 100.000):**
Diskon 20% = 20.000 → setelah diskon = 80.000 → PPN 5% dari 100.000 = 5.000 → **Total = 85.000**.

> Catatan: rumus di soal PDF adalah Subtotal → PPN 5% → Total = Subtotal + PPN. Diskon 20% dan keranjang (banyak menu) adalah tambahan di luar soal.

---

## 12. `lib/utils/format_rupiah.dart` — format angka

Mengubah angka `85000` menjadi teks `Rp 85.000`.

| Baris | Penjelasan |
|---|---|
| 1 | Fungsi `formatRupiah(num angka)` menerima angka (bulat/desimal). |
| 2 | `angka.round().toString()` → dibulatkan lalu jadi teks, misal `"85000"`. |
| 3 | `StringBuffer` = penampung teks untuk disusun. |
| 4 | Loop untuk setiap digit. |
| 5 | Kalau bukan digit pertama dan sisa digit kelipatan 3 → tulis titik `.` (pemisah ribuan). |
| 6 | Tulis digit saat ini. |
| 8 | Kembalikan `"Rp "` + hasilnya. |

---

## 13. `lib/components/ikon_keranjang.dart` — ikon keranjang di AppBar

| Baris | Penjelasan |
|---|---|
| 12 | Ambil `TransaksiController` yang sudah dibuat di `main.dart` dengan `Get.find`. |
| 13 | `Obx` supaya ikon ikut berubah saat jumlah barang berubah. |
| 14–15 | `IconButton`; ditekan → `Get.toNamed(Routes.transaksi)` (buka halaman keranjang). |
| 16–19 | `Badge` = bulatan angka kecil di pojok ikon; hanya terlihat bila `jumlahBarang > 0`. Ikonnya `Icons.shopping_cart`. |

---

## 14. `lib/page/main_menu_page.dart` & `lib/controller/main_menu_controller.dart` — menu bawah (3 tab)

**`main_menu_controller.dart`**

| Baris | Penjelasan |
|---|---|
| 3–5 | Import halaman tab Feat, Home, Profile. |
| 8 | `selectedIndex` = tab yang sedang aktif (0 = Home), reaktif. |
| 10–12 | `changePage(index)`: ganti tab aktif. |
| 14 | `listPages`: daftar halaman tab: `HomePage`, `FeatPage`, `ProfilePage`. |
| 16 | `listTitles`: judul tab (`Home`, `Feat`, `Profile`). |
| 18–22 | `listIcons`: ikon tiap tab. |

**`main_menu_page.dart`**

| Baris | Penjelasan |
|---|---|
| 8 | Membuat `MainMenuController`. |
| 12 | `Obx` supaya tampilan berubah saat `selectedIndex` berubah. |
| 14–17 | `AppBar` judulnya mengikuti tab aktif. |
| 18–21 | `IndexedStack` menampilkan **satu** halaman sesuai `index` tapi semua halaman tetap hidup (data tab tidak hilang saat pindah tab). |
| 22–32 | `BottomNavigationBar`: `currentIndex` = tab aktif, `onTap` = `changePage`, `items` dibuat dengan `for` dari `listTitles`/`listIcons`. |

---

## 15. `lib/Menu/home.dart` — tab Home (ListView.builder)

| Baris | Penjelasan |
|---|---|
| 11 | Ambil data menu dengan `Get.put(ListmakananController())`. |
| 13–15 | `Column` rata kiri. |
| 16–22 | Judul "Daftar Menu Makanan". |
| 24–26 | `SizedBox(height: 240)`: tinggi harus dibatasi supaya ListView **horizontal** bisa tampil di dalam Column. |
| 27 | `Obx` supaya daftar ikut update. |
| 28–30 | `ListView.builder` arah **horizontal**; `itemCount` = jumlah menu. `builder` hanya membuat item yang terlihat (hemat memori). |
| 32 | Ambil satu makanan sesuai `index`. |
| 34–37 | `InkWell` membuat kartu bisa ditekan; ditekan → `Get.toNamed(Routes.detail_makanan, arguments: makanan)` — pindah ke halaman detail sambil mengirim data makanan. |
| 38–51 | Kotak kartu: lebar 160, margin, warna putih, sudut membulat, bayangan abu. |
| 54–69 | Gambar dari internet (`Image.network`), sudut atas membulat; kalau gagal muat (`errorBuilder`) tampil ikon makanan abu. |
| 71–76 | Nama makanan, tebal, di tengah. |
| 78–83 | Harga warna hijau, tebal. |

---

## 16. `lib/page/list_makanan_page.dart` — halaman daftar (dengan hapus swipe)

| Baris | Penjelasan |
|---|---|
| 10 | Membuat controller daftar makanan. |
| 15–18 | `AppBar` "List Makanan" + `IkonKeranjang` di kanan. |
| 21–22 | `Obx` + `ListView.builder` (vertikal). |
| 25 | Ambil makanan ke-`index`. |
| 26–28 | `Dismissible` = item bisa digeser untuk dihapus (arah kanan ke kiri), `key` unik dari nama makanan. |
| 29–42 | Latar merah dengan ikon tong sampah yang muncul saat digeser. |
| 43–50 | `onDismissed`: hapus item dari daftar (`removeAt`) dan tampilkan snackbar. |
| 51–54 | `InkWell`: ditekan → ke halaman detail dengan `arguments`. |
| 55–72 | `Card` berisi `ListTile`: judul = nama, subtitle = harga, trailing = panah `>`. |

---

## 17. `lib/page/detail_makanan_page.dart` — halaman detail

| Baris | Penjelasan |
|---|---|
| 15 | `Get.arguments` = data makanan yang dikirim dari halaman sebelumnya. |
| 16 | `Get.find<TransaksiController>()` = ambil controller keranjang. |
| 19–22 | `AppBar` judul = nama makanan, di kanan ada `IkonKeranjang`. |
| 23 | `SingleChildScrollView` supaya bisa scroll. |
| 28–38 | Gambar makanan lebar penuh, tinggi 220, `fit: cover`; ada gambar pengganti kalau gagal. |
| 45–66 | Baris nama (kiri) dan harga hijau (kanan); `Expanded` memastikan nama panjang tidak overflow. |
| 70–82 | Baris rating: ikon bintang kuning + angka rating. |
| 86–96 | Judul "Deskripsi Makanan" dan isi deskripsi. |
| 101–123 | Judul "Ulasan Pembeli" dan kotak abu muda berisi review (miring, diberi tanda kutip). |
| 127–144 | Tombol **Tambah ke Keranjang**: memanggil `keranjang.tambahKeKeranjang(makanan)` lalu snackbar "ditambahkan". |
| 148–161 | Tombol **Beli Sekarang**: tambahkan ke keranjang lalu langsung `Get.toNamed(Routes.transaksi)`. |

---

## 18. `lib/controller/detail_makanan_controller.dart`

Controller untuk menyalin data dari `Get.arguments` ke variabel (`nama`, `harga`, `deskripsi`, `gambar`, `rating`, `review`) di `onInit()`. **Catatan jujur:** saat ini file ini **tidak dipakai** oleh halaman detail (halaman detail langsung membaca `Get.arguments`). File ini sisa dari kerangka awal dan tidak mempengaruhi aplikasi.

---

## 19. `lib/page/transaksi_page.dart` — halaman keranjang

| Baris | Penjelasan |
|---|---|
| 12 | Ambil controller keranjang (`Get.find`). |
| 16–17 | `Scaffold` + `AppBar` "Keranjang". |
| 18 | `Obx` supaya halaman ikut berubah saat isi keranjang berubah. |
| 19–31 | Kalau keranjang **kosong** → tampil ikon + tulisan "Keranjang masih kosong". |
| 33–44 | Kalau ada isi: `Column` berisi `Expanded(ListView.builder)` — daftar item, memakai fungsi `itemKeranjang`. |
| 46–53 | Panel bawah: container putih dengan bayangan. |
| 54–56 | `SafeArea(top: false)` agar tidak tertutup tombol navigasi HP. |
| 60–64 | Judul "Rincian Pembayaran" + `rincian()`. |
| 66–75 | Tombol **Bayar**; ditekan memanggil `konfirmasi(context)` (membuka dialog). |
| 87–150 | `itemKeranjang(item)`: satu baris keranjang → `Card` berisi gambar (70×70, sudut membulat), nama, harga, tombol **−** (`kurang`), angka jumlah, tombol **+** (`tambah`), total harga baris (`item.totalHarga`), dan tombol hapus merah (`hapus`). Bagian jumlah dibungkus `Obx` karena `jumlah` reaktif. |
| 153–168 | `rincian()`: baris **Subtotal**, **Diskon (20%)** (merah, dengan tanda "−"), **Setelah Diskon**, **PPN (5%)**, garis, **Total Bayar** (besar, hijau). |
| 170–184 | `baris(label, nilai)`: fungsi pembuat satu baris "label di kiri – nilai di kanan" (`spaceBetween`); parameter `besar` untuk total, `warna` untuk diskon merah. |
| 187–219 | `konfirmasi(context)`: `AlertDialog` "Konfirmasi Pembayaran" berisi daftar item (nama x jumlah dan harga), garis, lalu `rincian()`. Tombol "Tutup". |

---

## 20. `lib/model/team_model.dart` — data tim bola (hasil API)

| Baris | Penjelasan |
|---|---|
| 2 | Import `dart:convert`. |
| 4–5 | `premierLeagueModelFromJson`: JSON → objek. |
| 7–8 | `premierLeagueModelToJson`: objek → JSON. |
| 10–15 | `PremierLeagueModel` punya `List<Team> teams` (daftar tim) dan konstruktor. |
| 17–20 | `fromJson`: ambil `json["teams"]` (kalau `null` diganti list kosong `[]`) lalu tiap elemen diubah menjadi `Team`. |
| 22–24 | `toJson`. |
| 27–32 | Class `Team` dengan field `idTeam`, `strTeam` (nama klub), `strStadium` (stadion), `strBadge` (URL logo), `strDescriptionEn`. |
| 34–40 | Konstruktor `Team`. |
| 42–48 | `Team.fromJson`: ambil tiap nilai; `?? ""` artinya kalau `null` pakai teks kosong (aman dari crash). |
| 50–56 | `toJson`. |

---

## 21. `lib/controller/team_controller.dart` — ambil data klub dari API

| Baris | Penjelasan |
|---|---|
| 7 | `isLoading` — sedang memuat atau tidak (reaktif). |
| 8 | `errorMessage` — pesan error (kosong = tidak ada error). |
| 9 | `listTeam` — daftar tim hasil API. |
| 11–15 | `onInit()` dijalankan otomatis saat controller dibuat → langsung `fetchTeams()` (ambil data). |
| 17 | `fetchTeams()` fungsi async. |
| 19–20 | Loading dinyalakan, error dikosongkan. |
| 21–22 | Alamat API TheSportsDB: daftar tim liga *English Premier League*. |
| 23 | `http.get` dengan batas waktu 20 detik (`timeout`). |
| 25–26 | Kalau status 200: JSON diubah menjadi model lalu isi `listTeam` dengan `.teams`. |
| 27–29 | Kalau bukan 200: isi pesan error dengan kode status. |
| 30–32 | `catch`: pesan "Gagal memuat data. Cek koneksi internet anda." |
| 33–35 | `finally`: apa pun hasilnya, loading dimatikan. |

---

## 22. `lib/Menu/feat.dart` — tab Feat (data dari REST API)

| Baris | Penjelasan |
|---|---|
| 11 | Membuat `TeamController` (otomatis memanggil API). |
| 13 | `Obx` supaya tampilan ikut berubah. |
| 14–16 | Kalau `isLoading` → tampil `CircularProgressIndicator` di tengah (syarat soal). |
| 18–34 | Kalau ada error → tampil ikon wifi mati, pesan error, dan tombol "Coba lagi" (`fetchTeams`). |
| 36–37 | `RefreshIndicator` → tarik layar ke bawah untuk memuat ulang. |
| 38–40 | `ListView.builder` dengan jumlah = jumlah tim. |
| 42 | Ambil satu tim. |
| 43–66 | `Card` + `ListTile`: logo klub (`leading`, pakai `team.strBadge`), nama klub (`title`), stadion dengan ikon (`subtitle`). Jika gambar gagal tampil ikon perisai. |

---

## 23. `lib/Menu/profile.dart` — tab Profile

| Baris | Penjelasan |
|---|---|
| 3–5 | Konstanta data diri: `kNama` ("Jauza Syalia"), `kKelas` ("XI PPLG 1 / No. Absen 15"), `kBio` ("Saya siswi 11 PPLG 1"). |
| 7 | `kOrange` = warna tema profil. |
| 14 | `SingleChildScrollView` supaya bisa di-scroll. |
| 17–24 | Header oranye dengan sudut bawah membulat. |
| 27–35 | **`CircleAvatar`** (foto bulat): lingkaran luar putih (jadi bingkai) dan lingkaran dalam berisi foto dari `AssetImage('assets/profile.png')`. |
| 37–42 | Nama dengan teks putih tebal ukuran 24. |
| 46 | `Transform.translate` menggeser kartu naik 32 px agar menumpuk di header. |
| 52–65 | Tiga kartu info (`_InfoCard`): Kelas/No. Absen, Bio Singkat, Konsentrasi PPLG. |
| 76–117 | `_InfoCard`: widget `Card` (elevation 4, sudut 16) berisi ikon di lingkaran dan dua teks (judul abu kecil, isi tebal). Awalan `_` artinya hanya dipakai di file ini. |

> **Catatan:** nomor absen "15" belum dikonfirmasi — mohon dicek kebenarannya.

---

## 24. `pubspec.yaml` — konfigurasi proyek

| Bagian | Penjelasan |
|---|---|
| `name: pas` | Nama proyek. |
| `environment: sdk: ^3.13.0` | Versi Dart minimal. |
| `get: ^4.7.3` | Library GetX. |
| `http: ^1.6.0` | Library untuk memanggil API. |
| `cupertino_icons` | Ikon gaya iOS (bawaan). |
| `uses-material-design: true` | Mengaktifkan ikon Material. |
| `assets: - assets/profile.png` | Mendaftarkan foto profil agar bisa dipakai `AssetImage`. **Tanpa daftar ini foto tidak muncul.** |

---

## 25. Kemungkinan pertanyaan guru & jawaban singkat

1. **Apa itu GetX / kenapa dipakai?** Library untuk state management, routing, dan snackbar sehingga kode lebih ringkas.
2. **Apa bedanya `Obx` dan `setState`?** `Obx` otomatis memperbarui hanya bagian UI yang memakai variabel `.obs`; tidak perlu `StatefulWidget`.
3. **Kenapa `async`/`await`?** Karena memanggil API butuh waktu; `await` menunggu respon tanpa membekukan aplikasi.
4. **Kenapa ada `try-catch`?** Menangani error jaringan supaya aplikasi tidak crash.
5. **Apa fungsi model?** Mengubah JSON dari API menjadi objek Dart yang rapi.
6. **Kenapa `ListView.builder`?** Hanya membangun item yang tampil sehingga hemat memori.
7. **Bagaimana data dikirim ke halaman detail?** `Get.toNamed(rute, arguments: makanan)` lalu diterima dengan `Get.arguments`.
8. **Bagaimana PPN dan diskon dihitung?** Diskon 20% dari subtotal; PPN 5% dari subtotal awal; total = (subtotal − diskon) + PPN.
9. **Kenapa 5% ditulis 0,05?** 5 ÷ 100 = 0,05. (0,5 berarti 50%.)
10. **Kenapa keranjang dibuat `permanent`?** Agar isinya tidak hilang saat pindah halaman.
11. **Apa arti import yang dicoret/garis bergelombang di editor?** Import itu tidak dipakai di file tersebut (peringatan *unused import*). Tidak membuat error; boleh dihapus.
