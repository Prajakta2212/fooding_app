import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:itemlist/bloc/cartbloc.dart';
import 'package:itemlist/screens/detailscreen.dart';
import 'package:itemlist/screens/homescreen.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

class cartscreen extends StatefulWidget {
  @override
  State<cartscreen> createState() => _cartscreenState();
}

class _cartscreenState extends State<cartscreen> {
  late Razorpay _razorpay;

  @override
  void initState() {
    super.initState();

    _razorpay = Razorpay();

    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
  }

  /// 💳 OPEN PAYMENT
  void openCheckout(double amount) {
    var options = {
      'key': 'rzp_test_SaDgDWeZKc5ADR', // 🔥 replace with your key
      'amount': (amount * 100).toInt(),
      'name': 'Hotel App',
      'description': 'Food Order Payment',
      'prefill': {
        'contact': '9876543210',
        'email': 'test@gmail.com'
      }
    };

    _razorpay.open(options);
  }

  /// ✅ SUCCESS
  void _handlePaymentSuccess(PaymentSuccessResponse response) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Payment Successful 🎉")),
    );

      Navigator.pushReplacement(
    context,
    MaterialPageRoute(builder: (_) => HomeScreen("user")),
  );
  }

  /// ❌ ERROR
  void _handlePaymentError(PaymentFailureResponse response) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Payment Failed ❌")),
    );
  }

  void _handleExternalWallet(ExternalWalletResponse response) {}

  @override
  void dispose() {
    _razorpay.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Your Cart 🛒"),
        backgroundColor: Colors.orange,
      ),

      body: BlocBuilder<cartbloc, cartstate>(
        builder: (context, state) {

          /// ❌ EMPTY
          if (state.Cartitem.isEmpty) {
            return const Center(child: Text("Cart is empty"));
          }

          /// 💰 TOTAL
          double total = state.Cartitem.fold(
            0,
            (sum, item) => sum + (item.price),
          );

          return Column(
            children: [

              /// 🛒 LIST
              Expanded(
                child: ListView.builder(
                  itemCount: state.Cartitem.length,
                  itemBuilder: (context, index) {
                    var foods = state.Cartitem[index];

                    return Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),

                      child: InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => DetailScreen(foods),
                            ),
                          );
                        },

                        child: Card(
                          elevation: 4,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),

                          child: Padding(
                            padding: const EdgeInsets.all(12),

                            child: Row(
                              children: [

                                /// 🍔 IMAGE
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: Image.network(
                                    foods.thumbnail ,
                                    height: 80,
                                    width: 80,
                                    fit: BoxFit.cover,
                                  ),
                                ),

                                const SizedBox(width: 12),

                                /// 📄 DETAILS
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [

                                      Text(
                                        foods.title,
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),

                                      const SizedBox(height: 6),

                                      Text(
                                        "₹${foods.price}",
                                        style: const TextStyle(
                                          color: Colors.orange,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                /// ❌ REMOVE
                                IconButton(
                                  icon: const Icon(
                                    Icons.remove_circle,
                                    color: Colors.red,
                                  ),
                                  onPressed: () {
                                    context
                                        .read<cartbloc>()
                                        .add(cartremove(foods));

                                    ScaffoldMessenger.of(context)
                                        .showSnackBar(
                                      const SnackBar(
                                          content:
                                              Text("Removed from cart")),
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              /// 💰 TOTAL + CHECKOUT
              Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 6,
                      color: Colors.black12,
                    )
                  ],
                ),

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [

                    /// TOTAL
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Total",
                            style: TextStyle(color: Colors.grey)),
                        Text(
                          "₹${total.toStringAsFixed(2)}",
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    /// 💳 CHECKOUT
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 24, vertical: 12),
                      ),
                      onPressed: () {
                        openCheckout(total); // 🔥 PAYMENT HERE
                      },
                      child: const Text("Checkout"),
                    )
                  ],
                ),
              )
            ],
          );
        },
      ),
    );
  }
}