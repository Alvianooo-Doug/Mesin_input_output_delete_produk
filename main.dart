// File: main.dart

import 'dart:io';
import 'produk.dart';
import 'produksususteril.dart';
import 'produksusuuht.dart';

// Penyimpanan data menggunakan polymorphism (List<Produk>) dan Auto-Increment ID
List<Produk> katalog = [];
int nomor = 1;

void main() {
  bool berjalan = true;

  // Perulangan utama menu CLI
  while (berjalan) {
    tampilMenu();
    stdout.write('Pilih menu (1/2/3): ');
    String? pilihan = stdin.readLineSync();

    switch (pilihan) {
      case '1':
        tambahProduk();
        break;
      case '2':
        lihatProduk();
        break;
      case '3':
        hapusProduk();
        break;
      default:
        print('Pilihan tidak valid! Silakan masukkan angka 1, 2, atau 3.\n');
    }
  }
}

// Menampilkan Judul dan Pilihan Menu Utama
void tampilMenu() {
  print('\n--Supermarket Apa Adanya--');
  print('(1) Tambah Produk');
  print('(2) Lihat Produk');
  print('(3) Hapus Produk');
}

// ==========================================
// FITUR 1: TAMBAH PRODUK (MENU 1)
// ==========================================
void tambahProduk() {
  print('\nPilih Jenis Produk:');
  print('(1) Produk Susu Steril');
  print('(2) Produk Susu UHT');
  stdout.write('Pilihan: ');
  String? jenis = stdin.readLineSync();

  if (jenis == '1') {
    // Input Data Susu Steril
    stdout.write('Nama Produk: ');
    String nama = stdin.readLineSync() ?? '';

    stdout.write('Harga Produk: ');
    double harga = double.parse(stdin.readLineSync() ?? '0');

    stdout.write('Kemasan (1. Kaca / 2. Kaleng): ');
    String? pilihKemasan = stdin.readLineSync();
    String kemasan = '';
    if (pilihKemasan == '1') {
      kemasan = 'Kaca';
    } else if (pilihKemasan == '2') {
      kemasan = 'Kaleng';
    } else {
      kemasan = '';
    }

    // Buat objek Produksususteril
    Produksususteril susuSteril = Produksususteril(
      id: nomor,
      nama: nama,
      harga: harga,
      kemasan: kemasan,
    );

    // Konfirmasi Diskon
    stdout.write('Apakah ada diskon? (ya/tidak): ');
    String? adaDiskon = stdin.readLineSync()?.toLowerCase();

    if (adaDiskon == 'ya') {
      stdout.write('Masukkan persentase diskon (tanpa tanda %): ');
      int persen = int.parse(stdin.readLineSync() ?? '0');

      if (persen > 0) {
        // Memanggil method hargaDiskon dari mixin Diskon dan menyimpannya lewat setter
        double hasilDiskon = susuSteril.hargaDiskon(persen, harga);
        susuSteril.sethargadiskon = hasilDiskon;
      }
    }

    katalog.add(susuSteril);
    nomor++;
    print('Produk berhasil ditambahkan');

  } else if (jenis == '2') {
    // Input Data Susu UHT
    stdout.write('Nama Produk: ');
    String nama = stdin.readLineSync() ?? '';

    stdout.write('Harga Produk: ');
    double harga = double.parse(stdin.readLineSync() ?? '0');

    stdout.write('Rasa Produk: ');
    String rasa = stdin.readLineSync() ?? '';

    // Buat objek Produksusuuht
    Produksusuuht susuUht = Produksusuuht(
      id: nomor,
      nama: nama,
      harga: harga,
      rasa: rasa,
    );

    katalog.add(susuUht);
    nomor++;
    print('Produk berhasil ditambahkan');

  } else {
    print('Pilihan jenis produk tidak valid.');
  }
}

// ==========================================
// FITUR 2: LIHAT PRODUK (MENU 2)
// ==========================================
void lihatProduk() {
  print('');
  if (katalog.isEmpty) {
    print('Katalog masih kosong');
    return;
  }

  // Iterasi list katalog dengan pengecekan tipe objek (is)
  for (int i = 0; i < katalog.length; i++) {
    int noUrut = i + 1;
    Produk item = katalog[i];

    if (item is Produksususteril) {
      // Format output untuk Susu Steril
      String infoDiskon = item.gethargadiskon > 0
          ? '${item.gethargadiskon}'
          : 'Tidak ada Diskon';

      print(
        '$noUrut. id: ${item.getid} | ${item.getnama} | ${item.getharga} | ${item.getkemasan} | $infoDiskon',
      );
    } else if (item is Produksusuuht) {
      // Format output untuk Susu UHT
      print(
        '$noUrut. id: ${item.getid} | ${item.getnama} | ${item.getharga} | ${item.getrasa}',
      );
    }
  }
}

// ==========================================
// FITUR 3: HAPUS PRODUK (MENU 3)
// ==========================================
void hapusProduk() {
  // Menampilkan daftar produk terlebih dahulu
  lihatProduk();

  // Jika katalog kosong, batalkan proses hapus
  if (katalog.isEmpty) {
    return;
  }

  stdout.write('\nMasukkan ID produk yang ingin dihapus: ');
  int idHapus = int.parse(stdin.readLineSync() ?? '-1');

  // Mencari indeks berdasarkan getid di dalam list katalog
  int indexKetemu = -1;
  for (int i = 0; i < katalog.length; i++) {
    if (katalog[i].getid == idHapus) {
      indexKetemu = i;
      break;
    }
  }

  // Validasi jika ID tidak ditemukan
  if (indexKetemu == -1) {
    print('Produk tidak ada dalam list');
  } else {
    String namaProduk = katalog[indexKetemu].getnama;
    stdout.write('Apakah Anda yakin hapus produk $namaProduk? (ya/tidak): ');
    String? konfirmasi = stdin.readLineSync()?.toLowerCase();

    if (konfirmasi == 'ya') {
      katalog.removeAt(indexKetemu);
      print('Produk berhasil dihapus');
    } else {
      print('Produk tidak jadi dihapus');
    }
  }
}