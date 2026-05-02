import 'package:flutter_bloc/flutter_bloc.dart';
import 'product_state.dart';
import 'package:utd_advanced_app/features/product/domain/product_service.dart';

class ProductCubit extends Cubit<ProductState> {
  // Cubit ini butuh Service untuk mengambil data (ingat konsep DI!)
  final ProductService _service;

  // Saat pertama kali diciptakan, set state ke 'ProductLoading'
  ProductCubit(this._service) : super(ProductLoading());

  // Fungsi yang nanti dipanggil dari UI
  Future<void> fetchAllProducts() async {
    // 1. Ubah state ke Loading
    emit(ProductLoading());

    try {
      // 2. Ambil data dari Service (pakai await)
      final data = await _service.fetchProducts();

      // 3. Jika berhasil, kirim state Loaded
      emit(ProductLoaded(data));
    } catch (e) {
      // 4. Jika gagal/error, kirim state Error
      emit(ProductError('Gagal memuat produk: $e'));
    }
  }
}
