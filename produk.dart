// File: produk.dart

abstract class Produk {
  int _id;
  String _nama;
  double _berat;
  double _harga;

  Produk({
    required int id,
    required String nama,
    double berat = 0.0,
    required double harga,
  })  : _id = id,
        _nama = nama,
        _berat = berat,
        _harga = harga;

  // Getter
  int get getid => _id;
  String get getnama => _nama;
  double get getberat => _berat;
  double get getharga => _harga;

  // Setter
  set setid(int id) => _id = id;
  set setnama(String nama) => _nama = nama;
  set setberat(double berat) => _berat = berat;
  set setharga(double harga) => _harga = harga;
}

// Mixin Diskon digabung di sini
mixin Diskon {
  double _hargadiskon = 0;

  // Getter & Setter untuk harga diskon
  double get gethargadiskon => _hargadiskon;
  set sethargadiskon(double hargadiskon) => _hargadiskon = hargadiskon;

  // Method untuk menghitung harga setelah diskon
  double hargaDiskon(int persen, double harga) {
    return harga - (harga * persen / 100);
  }
}