import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:bakery_app/src/features/product/data/product_model.dart';

class ProductRepository {
  final SupabaseClient supabase = Supabase.instance.client;

  Future<List<ProductModel>> getProducts() async {
    try {
      final response = await supabase
          .from('products')
          .select()
          .order('name', ascending: true);

      return (response as List)
          .map((e) => ProductModel.fromMap(Map<String, dynamic>.from(e)))
          .toList();
    } catch (e) {
      throw Exception("Gagal mengambil produk: $e");
    }
  }

  Future<String> getUserName() async {
    try {
      final user = supabase.auth.currentUser;
      if (user == null) return "User";

      final displayName = user.userMetadata?['display_name'];
      return displayName ?? user.email ?? "User";
    } catch (e) {
      throw Exception("Gagal mengambil data user: $e");
    }
  }
}
