import 'package:flutter/material.dart';
import '../models/product.dart';
import 'detail_screen.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final List<Product> products = [
    Product(
      name: "MacBook Pro",
      description: "Laptop profesional M3",
      price: 2500,
      imageUrl: "https://picsum.photos/300?1",
    ),
    Product(
      name: "iPhone 15",
      description: "128GB - Cámara 48MP",
      price: 1200,
      imageUrl: "https://picsum.photos/300?2",
    ),
    Product(
      name: "AirPods Pro",
      description: "Cancelación de ruido",
      price: 299,
      imageUrl: "https://picsum.photos/300?3",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: Text(
          "Modern Shop",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.5,
            color: Colors.grey.shade900,
          ),
        ),
        centerTitle: false,
        actions: [
          IconButton(
            icon: Icon(Icons.search, color: Colors.grey.shade800, size: 26),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(Icons.favorite_border, color: Colors.grey.shade800, size: 24),
            onPressed: () {},
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 8), // Reducido el padding inferior
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Sección de bienvenida
                Padding(
                  padding: const EdgeInsets.only(left: 4, bottom: 12), // Reducido bottom padding
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Bienvenido 👋",
                        style: TextStyle(
                          fontSize: 14, // Reducido tamaño
                          color: Colors.grey.shade600,
                        ),
                      ),
                      const SizedBox(height: 2), // Reducido espacio
                      Text(
                        "Productos Destacados",
                        style: TextStyle(
                          fontSize: 20, // Reducido tamaño
                          fontWeight: FontWeight.bold,
                          color: Colors.grey.shade900,
                          letterSpacing: -0.3,
                        ),
                      ),
                    ],
                  ),
                ),
                
                // GridView de productos
                Expanded(
                  child: GridView.builder(
                    itemCount: products.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 12, // Reducido spacing
                      crossAxisSpacing: 12, // Reducido spacing
                      childAspectRatio: 0.7, // Ajustado para mejor proporción
                    ),
                    itemBuilder: (context, index) {
                      final product = products[index];

                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            PageRouteBuilder(
                              pageBuilder: (context, animation, secondaryAnimation) => 
                                  DetailScreen(product: product),
                              transitionsBuilder: (context, animation, secondaryAnimation, child) {
                                return FadeTransition(
                                  opacity: animation,
                                  child: child,
                                );
                              },
                            ),
                          );
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20), // Reducido border radius
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.03),
                                blurRadius: 10, // Reducido blur
                                offset: const Offset(0, 4), // Reducido offset
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Imagen con badge
                              Stack(
                                children: [
                                  ClipRRect(
                                    borderRadius: const BorderRadius.vertical(
                                      top: Radius.circular(20), // Coincide con container
                                    ),
                                    child: Image.network(
                                      product.imageUrl,
                                      height: 110, // Altura fija reducida
                                      width: double.infinity,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  Positioned(
                                    top: 6,
                                    right: 6,
                                    child: Container(
                                      padding: const EdgeInsets.all(4), // Reducido padding
                                      decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(0.9),
                                        shape: BoxShape.circle,
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withOpacity(0.1),
                                            blurRadius: 3,
                                          ),
                                        ],
                                      ),
                                      child: Icon(
                                        Icons.favorite_border,
                                        size: 14, // Reducido tamaño
                                        color: Colors.grey.shade700,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              
                              // Información del producto
                              Padding(
                                padding: const EdgeInsets.all(8.0), // Reducido padding
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      product.name,
                                      style: const TextStyle(
                                        fontSize: 13, // Reducido tamaño
                                        fontWeight: FontWeight.w600,
                                        letterSpacing: -0.2,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 2), // Reducido espacio
                                    Text(
                                      product.description,
                                      style: TextStyle(
                                        fontSize: 11, // Reducido tamaño
                                        color: Colors.grey.shade600,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 4), // Reducido espacio
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          "\$${product.price}",
                                          style: const TextStyle(
                                            fontSize: 14, // Reducido tamaño
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black,
                                          ),
                                        ),
                                        Container(
                                          padding: const EdgeInsets.all(4), // Reducido padding
                                          decoration: BoxDecoration(
                                            color: Colors.black,
                                            borderRadius: BorderRadius.circular(8), // Reducido
                                          ),
                                          child: const Icon(
                                            Icons.add_shopping_cart,
                                            color: Colors.white,
                                            size: 14, // Reducido tamaño
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}