import 'package:bakery_app/src/shared/widget/app_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:gap/gap.dart';
import 'package:bakery_app/src/shared/helper/currency.dart';
import 'package:bakery_app/src/shared/constant/color.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:geolocator/geolocator.dart';

class ProductDetailScreen extends StatefulWidget {
  final Map<String, dynamic> product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  final supabase = Supabase.instance.client;
  int quantity = 1;
  bool isOrdering = false;

  Future<void> _placeOrder() async {
    setState(() => isOrdering = true);

    try {
      final user = supabase.auth.currentUser;
      if (user == null) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("Kamu belum login.")));
        return;
      }

      // 🔹 Ambil display_name langsung dari user metadata
      final displayName =
          user.userMetadata?['display_name'] ?? user.email ?? 'User';

      // Minta izin lokasi
      LocationPermission permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("Izin lokasi ditolak.")));
        return;
      }

      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      // Masukkan data order
      await supabase.from('orders').insert({
        'user_id': user.id,
        'customer_name': displayName, // ✅ gunakan display_name
        'latitude': position.latitude,
        'longitude': position.longitude,
        'product_id': widget.product['id'],
        'price': widget.product['price'] * quantity,
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "$quantity x ${widget.product['name']} berhasil dipesan oleh $displayName!",
          ),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      debugPrint("❌ Error place order: $e");
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Gagal memesan: $e")));
    } finally {
      setState(() => isOrdering = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    final name = product['name'] ?? 'Produk';
    final price = product['price'] ?? 0;
    final imageUrl = product['image_url'] ?? "";
    final description =
        product['description'] ?? 'Deskripsi produk belum tersedia.';

    return Scaffold(
      appBar: AppBar(
        backgroundColor: kColorLighterPrimary,
        title: Text(
          name,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gambar produk
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child:Image.network(
                        imageUrl,
                        fit: BoxFit.cover,
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return const Center(
                            child: SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                          );
                        },
                        errorBuilder: (context, error, stackTrace) => Container(
                          color: Colors.grey.shade300,
                          child: const Center(
                            child: Icon(
                              TablerIcons.cake,
                              size: 40,
                              color: Colors.brown,
                            ),
                          ),
                        ),
                      ),
            ),
            const Gap(20),
            Text(
              name,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const Gap(8),
            Text(
              CurrencyHelper.formatRupiah(price),
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: kColorDarkerPrimary,
              ),
            ),
            const Gap(16),
            const Text(
              "Deskripsi",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const Gap(6),
            Text(
              description,
              style: const TextStyle(fontSize: 14, color: Colors.black87),
            ),
            const Gap(20),
            // Quantity
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Jumlah",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.grey.shade200,
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          if (quantity > 1) setState(() => quantity--);
                        },
                        icon: const Icon(TablerIcons.minus),
                      ),
                      Text(
                        quantity.toString(),
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      IconButton(
                        onPressed: () => setState(() => quantity++),
                        icon: const Icon(TablerIcons.plus),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const Gap(30),
            // Tombol Pesan
            AppButton(
              onPressed: _placeOrder,
              label: "Pesan Sekarang",
              isLoading: isOrdering,
              icon: TablerIcons.shopping_cart,
            ),
          ],
        ),
      ),
    );
  }
}
