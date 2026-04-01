import 'package:flutter/material.dart';
import '../models/product.dart';

class OrderScreen extends StatefulWidget {
  final Product product;

  OrderScreen({required this.product});

  @override
  _OrderScreenState createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  int quantity = 0;
  String customerType = "Retail";

  double get totalPrice {
    double price = widget.product.price;

    if (customerType == "Dealer") {
      price *= 0.9; // 10% discount
    }

    return price * quantity;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.product.name)),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Text("MOQ: ${widget.product.moq}"),

            TextField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Enter Quantity"),
              onChanged: (value) {
                setState(() {
                  quantity = int.tryParse(value) ?? 0;
                });
              },
            ),

            DropdownButton<String>(
              value: customerType,
              items: ["Retail", "Dealer"]
                  .map((type) => DropdownMenuItem(
                        value: type,
                        child: Text(type),
                      ))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  customerType = value!;
                });
              },
            ),

            SizedBox(height: 20),

            Text("Total Price: ₹${totalPrice.toStringAsFixed(2)}"),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                if (quantity < widget.product.moq) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Quantity below MOQ")),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Order Placed")),
                  );
                }
              },
              child: Text("Place Order"),
            )
          ],
        ),
      ),
    );
  }
}