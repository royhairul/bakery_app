import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:bakery_app/src/shared/helper/currency.dart';
import 'package:bakery_app/src/shared/constant/color.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class OrderListScreen extends StatefulWidget {
  const OrderListScreen({super.key});

  @override
  State<OrderListScreen> createState() => _OrderListScreenState();
}

class _OrderListScreenState extends State<OrderListScreen> {
  final supabase = Supabase.instance.client;
  List<Map<String, dynamic>> orders = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchOrders();
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> _fetchOrders() async {
    if (!mounted) return;
    setState(() => isLoading = true);

    try {
      final user = supabase.auth.currentUser;
      if (user == null) {
        if (!mounted) return;
        setState(() {
          orders = [];
          isLoading = false;
        });
        return;
      }

      // ✅ Ambil data orders + produk terkait
      final data = await supabase
          .from('orders')
          .select('''
            id,
            customer_name,
            price,
            product_id,
            created_at,
            products (
              name,
              price
            )
          ''')
          .eq('user_id', user.id)
          .order('created_at', ascending: false)
          .then((value) => value as List<dynamic>);

      if (!mounted) return;
      setState(() {
        orders = data.map((e) {
          final order = Map<String, dynamic>.from(e);
          final product = order['products'] ?? {};
          final productPrice = product['price'] ?? 1;
          final totalPrice = order['price'] ?? 0;

          // ✅ Hitung jumlah produk
          final quantity = (productPrice > 0)
              ? (totalPrice / productPrice).round()
              : 0;

          return {
            ...order,
            'product_name': product['name'] ?? 'Produk Tidak Diketahui',
            'quantity': quantity,
          };
        }).toList();
      });
    } catch (e) {
      debugPrint("❌ Error fetch orders: $e");
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  Widget _buildOrderCard(Map<String, dynamic> order) {
    final createdAt = order['created_at'] != null
        ? DateTime.tryParse(order['created_at'])?.toLocal()
        : null;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: kColorPrimary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.shopping_bag_outlined,
              color: kColorPrimary,
            ),
          ),
          const Gap(12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  order['product_name'] ?? 'Nama Produk',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Gap(2),
                Text(
                  "Produk ID: ${order['product_id'] ?? '-'}",
                  style: const TextStyle(fontSize: 14, color: Colors.grey),
                ),

                const Gap(4),
                Text(
                  CurrencyHelper.formatRupiah(order['price'] ?? 0),
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: kColorPrimary,
                  ),
                ),
              ],
            ),
          ),
          if (createdAt != null)
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  "${createdAt.day}/${createdAt.month}/${createdAt.year}",
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
                const Gap(20),
                Text(
                  "x${order['quantity'] ?? 0}", // ✅ tampilkan jumlah
                  style: const TextStyle(fontSize: 14, color: Colors.grey),
                ),
              ],
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daftar Order"),
        backgroundColor: kColorPrimary,
        foregroundColor: Colors.white,
        actions: [
          IconButton(onPressed: _fetchOrders, icon: const Icon(Icons.refresh)),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : orders.isEmpty
          ? const Center(
              child: Text(
                "Belum ada order",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
            )
          : RefreshIndicator(
              onRefresh: _fetchOrders,
              child: ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: orders.length,
                separatorBuilder: (_, __) => const Gap(12),
                itemBuilder: (context, index) => _buildOrderCard(orders[index]),
              ),
            ),
    );
  }
}
