import '../data/product_repository.dart';
import '../domain/product_model.dart';

class ProductService {
  final ProductRepository repository;

  ProductService(this.repository);

  // Ambil semua produk
  Future<List<Product>> fetchProducts() async {
    return await repository.getAllProducts();
  }

  // Ambil detail produk
  Future<Product?> fetchProductDetail(String id) async {
    return await repository.getProductById(id);
  }
}
