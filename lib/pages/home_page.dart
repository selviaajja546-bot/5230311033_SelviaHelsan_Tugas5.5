import 'package:flutter/material.dart';
import '../models/product.dart';
import 'detail_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {

    final List<Product> products = [
      Product(
        name: "iPhone 15 Pro",
        image: "assets/iphone.jpg",
        category: "Smartphone",
        price: 1599,
        oldPrice: 1899,
        rating: 4.9,
        isBest: true,
      ),
      Product(
        name: "MacBook Air M2",
        image: "assets/macbook.jpg",
        category: "Laptop",
        price: 1299,
        oldPrice: 1499,
        rating: 4.8,
        isBest: false,
      ),
      Product(
        name: "Sony WH-1000XM5",
        image: "assets/headset.jpg",
        category: "Headset",
        price: 299,
        oldPrice: 399,
        rating: 4.7,
        isBest: true,
      ),
      Product(
        name: "Apple Watch S9",
        image: "assets/watch.jpg",
        category: "Smartwatch",
        price: 399,
        oldPrice: 499,
        rating: 4.8,
        isBest: false,
      ),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const Icon(Icons.arrow_back, color: Colors.black),
        title: const Text(
          "Electronic Store",
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
        actions: const [
          Icon(Icons.shopping_cart, color: Colors.black),
          SizedBox(width: 12),
          CircleAvatar(
            radius: 16,
            backgroundImage: AssetImage("assets/profile.jpg"),
          ),
          SizedBox(width: 12),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [

            Container(
              margin: const EdgeInsets.all(16),
              height: 150,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: const LinearGradient(
                  colors: [Color(0xFF0F2027), Color(0xFF203A43)],
                ),
              ),
              child: Row(
                children: [
                  const Padding(
                    padding: EdgeInsets.all(16),
                    child: Text(
                      "Mega Sale\nUp to 50%",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                  Expanded(
                    child: Image.asset(
                      "assets/banner.jpg",
                      fit: BoxFit.cover,
                    ),
                  )
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "All Categories",
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      border: Border.all(
                          color: Colors.grey.shade400),
                      borderRadius:
                          BorderRadius.circular(20),
                    ),
                    child: const Row(
                      children: [
                        Text("Sort by"),
                        Icon(Icons.keyboard_arrow_down)
                      ],
                    ),
                  )
                ],
              ),
            ),

            const SizedBox(height: 15),

            GridView.builder(
              shrinkWrap: true,
              physics:
                  const NeverScrollableScrollPhysics(),
              padding:
                  const EdgeInsets.symmetric(horizontal: 16),
              itemCount: products.length,
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 15,
                crossAxisSpacing: 15,
                childAspectRatio: 0.72,
              ),
              itemBuilder: (context, index) {
                final product = products[index];

                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      PageRouteBuilder(
                        pageBuilder: (_, __, ___) =>
                            DetailPage(product: product),
                        transitionsBuilder:
                            (_, animation, __, child) {
                          return SlideTransition(
                            position: Tween(
                              begin:
                                  const Offset(1, 0),
                              end: Offset.zero,
                            ).animate(animation),
                            child: child,
                          );
                        },
                      ),
                    );
                  },
                  child: Container(
                    padding:
                        const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                          BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color:
                              Colors.grey.shade300,
                          blurRadius: 10,
                        )
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [

                        if (product.isBest)
                          Container(
                            padding:
                                const EdgeInsets
                                    .symmetric(
                                        horizontal: 8,
                                        vertical: 4),
                            decoration:
                                BoxDecoration(
                              color: Colors.red,
                              borderRadius:
                                  BorderRadius
                                      .circular(
                                          10),
                            ),
                            child: const Text(
                              "Best Sale",
                              style: TextStyle(
                                  color:
                                      Colors.white,
                                  fontSize: 10),
                            ),
                          ),

                        Expanded(
                          child: Center(
                            child: Hero(
                              tag: product.name,
                              child: Image.asset(
                                  product.image),
                            ),
                          ),
                        ),

                        Text(
                          product.name,
                          style: const TextStyle(
                              fontWeight:
                                  FontWeight.bold),
                        ),

                        Text(
                          product.category,
                          style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 12),
                        ),

                        Row(
                          children: [
                            const Icon(
                                Icons.star,
                                color:
                                    Colors.orange,
                                size: 16),
                            Text(product.rating
                                .toString()),
                          ],
                        ),

                        const SizedBox(height: 6),

                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment
                                  .spaceBetween,
                          children: [

                            Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment
                                      .start,
                              children: [
                                Text(
                                  "\$${product.price}",
                                  style:
                                      const TextStyle(
                                    fontWeight:
                                        FontWeight
                                            .bold,
                                    fontSize: 16,
                                    color:
                                        Colors.blue,
                                  ),
                                ),
                                Text(
                                  "\$${product.oldPrice}",
                                  style:
                                      const TextStyle(
                                    decoration:
                                        TextDecoration
                                            .lineThrough,
                                    fontSize: 12,
                                    color:
                                        Colors.grey,
                                  ),
                                ),
                              ],
                            ),

                            Container(
                              decoration:
                                  const BoxDecoration(
                                color: Colors.blue,
                                shape:
                                    BoxShape.circle,
                              ),
                              child:
                                  const Padding(
                                padding:
                                    EdgeInsets.all(
                                        6),
                                child: Icon(
                                    Icons.add,
                                    color: Colors
                                        .white,
                                    size: 18),
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}