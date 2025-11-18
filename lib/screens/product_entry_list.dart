import 'package:flutter/material.dart';
import 'package:arena_hobby_shop/models/product_entry.dart';
import 'package:arena_hobby_shop/widgets/left_drawer.dart';
import 'package:arena_hobby_shop/widgets/product_entry_card.dart';
import 'package:arena_hobby_shop/screens/product_detail.dart';
import 'package:provider/provider.dart';
import 'package:pbp_django_auth/pbp_django_auth.dart';

class ProductEntryListPage extends StatefulWidget {
  const ProductEntryListPage({super.key});

  @override
  State<ProductEntryListPage> createState() => _ProductEntryListPageState();
}

class _ProductEntryListPageState extends State<ProductEntryListPage> {
  
  Future<List<ProductEntry>> fetchProducts(CookieRequest request) async {
    // LOCALHOST FIX
    final response = await request.get('http://localhost:8000/json/');
    
    List<ProductEntry> list = [];

    for (var d in response) {
      if (d != null) list.add(ProductEntry.fromJson(d));
    }

    return list;
  }

  @override
  Widget build(BuildContext context) {
    final request = context.watch<CookieRequest>();

    return Scaffold(
      appBar: AppBar(title: const Text("Product List")),
      drawer: const LeftDrawer(),

      body: FutureBuilder(
        future: fetchProducts(request),
        builder: (context, snapshot) {

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Text("Error: ${snapshot.error}"),
            );
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No products available"));
          }

          return ListView.builder(
            itemCount: snapshot.data!.length,
            itemBuilder: (_, index) => ProductEntryCard(
              product: snapshot.data![index],
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProductDetailPage(
                      product: snapshot.data![index],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
