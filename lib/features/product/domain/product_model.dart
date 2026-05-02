class Product {
  // ID dari FakeStoreAPI berupa angka (int), nama produk disebut 'title'
  final String id;
  final String name;
  final String image; // Kita tambah gambar biar keren

  Product({required this.id, required this.name, required this.image});

  // Fungsi sakti untuk mengubah JSON (Map) menjadi Objek Dart
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      // JSON dari API bentuknya angka, kita paksa jadi String (toString)
      id: json['id'].toString(),
      name: json['title'] ?? 'Tanpa Nama',
      image: json['image'] ?? '',
    );
  }
}
