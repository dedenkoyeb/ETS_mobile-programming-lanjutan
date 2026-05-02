import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:utd_advanced_app/features/product/domain/product_service.dart';
import '../../../../core/di/injection.dart';

class DetailPage extends StatelessWidget {
  final String productId;

  const DetailPage({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    final service = locator<ProductService>();

    return Scaffold(
      appBar: AppBar(title: const Text('Detail Produk')),

      body: FutureBuilder(
        future: service.fetchProductDetail(productId),
        builder: (context, snapshot) {
          // 1. Loading
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // 2. Error
          if (snapshot.hasError) {
            return const Center(
              child: Text('Terjadi kesalahan saat memuat data'),
            );
          }

          // 3. Data tidak ada
          if (!snapshot.hasData || snapshot.data == null) {
            return const Center(child: Text('Produk tidak ditemukan'));
          }

          final product = snapshot.data!;

          // 4. Success
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 20),

                // ✅ Gambar Produk
                Image.network(
                  product.image,
                  height: 200,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.error, size: 100),
                ),

                const SizedBox(height: 20),

                // ✅ Nama Produk
                Text(
                  product.name,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                // ✅ ID Produk
                Text('ID: ${product.id}', style: const TextStyle(fontSize: 16)),

                const SizedBox(height: 30),

                ElevatedButton(
                  onPressed: () => context.pop(),
                  child: const Text('Kembali'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
