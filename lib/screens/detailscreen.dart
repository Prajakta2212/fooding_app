import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:itemlist/bloc/cartbloc.dart';
import 'package:itemlist/model/modelfood.dart';

class DetailScreen extends StatelessWidget {
  final food body;

  DetailScreen(this.body);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(body.title),
        backgroundColor: Colors.orange,
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// 🍔 IMAGE
            Image.network(
              body.thumbnail ?? "",
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
            ),

            const SizedBox(height: 12),

            Padding(
              padding: const EdgeInsets.all(16),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  /// TITLE
                  Text(
                    body.title,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  /// PRICE
                  Text(
                    "₹${body.price}",
                    style: const TextStyle(
                      fontSize: 18,
                      color: Colors.orange,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  /// DESCRIPTION
                  Text(
                    body.description ?? "No description available",
                    style: const TextStyle(fontSize: 14),
                  ),

                  const SizedBox(height: 20),

                  /// CATEGORY
                  Text(
                    "Category: ${body.category ?? ''}",
                    style: const TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      /// 🛒 ADD TO CART BUTTON (BOTTOM)
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),

        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.orange,
            padding: const EdgeInsets.symmetric(vertical: 14),
          ),
          onPressed: () {
            context.read<cartbloc>().add(cartAdded(body));

            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Added to cart")),
            );
          },
          child: const Text("Add to Cart"),
        ),
      ),
    );
  }
}