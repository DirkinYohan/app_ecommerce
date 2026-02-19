import 'package:flutter/material.dart';

class CheckoutScreen extends StatelessWidget {
  final double total;

  const CheckoutScreen({super.key, required this.total});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Checkout")),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.lock, size: 60),
              const SizedBox(height: 20),
              Text("Total a pagar",
                  style: TextStyle(color: Colors.grey[600])),
              const SizedBox(height: 10),
              Text("\$${total}",
                  style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content:
                            Text("Pago simulado exitoso ✅"),
                      ),
                    );
                  },
                  child: const Text("Pagar ahora"),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
