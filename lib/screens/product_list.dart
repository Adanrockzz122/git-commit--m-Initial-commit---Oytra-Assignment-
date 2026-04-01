import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/product.dart';
import 'order_screen.dart';
import 'scanner_screen.dart';

class ProductListScreen extends StatefulWidget {
  @override
  _ProductListScreenState createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  final ApiService apiService = ApiService();
  late Future<List<Product>> products;

  @override
  void initState() {
    super.initState();
    products = apiService.fetchProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
  child: Icon(Icons.qr_code_scanner),
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ScannerScreen()),
    );
  },
),
      appBar: AppBar(title: Text("Products")),
      body: FutureBuilder<List<Product>>(
        future: products,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text("No products found"));
          }

          final productList = snapshot.data!;

          return ListView.builder(
            itemCount: productList.length,
            itemBuilder: (context, index) {
              final product = productList[index];

              return Card(
                margin: EdgeInsets.all(10),
                child: ListTile(
  title: Text(product.name),
  subtitle: Text(
    "Price: ₹${product.price} | MOQ: ${product.moq}",
  ),
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => OrderScreen(product: product),
      ),
    );
  },
),
              );
            },
          );
        },
      ),
    );
  }
}