// File: produksusuuht.dart
import 'produk.dart';

class Produksusuuht extends Produk {
  String _rasa;

  Produksusuuht({
    required int id,
    required String nama,
    required double harga,
    required String rasa,
  })  : _rasa = rasa,
        super(id: id, nama: nama, harga: harga);

  // Getter & Setter khusus rasa
  String get getrasa => _rasa;
  set setrasa(String rasa) => _rasa = rasa;
}