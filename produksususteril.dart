// File: produksususteril.dart
import 'produk.dart';

class Produksususteril extends Produk with Diskon {
  String _kemasan;

  Produksususteril({
    required int id,
    required String nama,
    required double harga,
    required String kemasan,
  })  : _kemasan = kemasan,
        super(id: id, nama: nama, harga: harga);

  // Getter & Setter khusus kemasan
  String get getkemasan => _kemasan;
  set setkemasan(String kemasan) => _kemasan = kemasan;
}