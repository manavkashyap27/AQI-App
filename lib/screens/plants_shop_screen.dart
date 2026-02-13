import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../models/plant.dart';
import 'checkout_screen.dart';
import 'plant_chat_screen.dart';

class PlantsShopScreen extends StatelessWidget {
  PlantsShopScreen({super.key});

  final List<Plant> plants = [
    Plant(
      name: 'Snake Plant',
      imageUrl: 'assets/images/snake_plant.jpg',
      pollutantType: 'Benzene, Formaldehyde, Trichloroethylene',
      price: 29.99,
      description: 'Excellent air purifier, easy to care for.',
    ),
    Plant(
      name: 'Peace Lily',
      imageUrl: 'assets/images/peace_lily.jpg',
      pollutantType: 'Benzene, Carbon Monoxide, Formaldehyde',
      price: 24.99,
      description: 'Beautiful blooms, great for indoor air quality.',
    ),
    Plant(
      name: 'Spider Plant',
      imageUrl: 'assets/images/spider_plant.jpg',
      pollutantType: 'Formaldehyde, Xylene, Carbon Monoxide',
      price: 19.99,
      description: 'Fast-growing, excellent air purifier.',
    ),
    Plant(
      name: 'Bamboo Palm',
      imageUrl: 'assets/images/bamboo_palm.jpg',
      pollutantType: 'Benzene, Trichloroethylene',
      price: 34.99,
      description: 'Natural humidifier, removes air toxins.',
    ),
    Plant(
      name: 'Dracaena',
      imageUrl: 'assets/images/dracaena.jpg',
      pollutantType: 'Benzene, Formaldehyde, Trichloroethylene',
      price: 27.99,
      description: 'Low maintenance, effective air purifier.',
    ),
    Plant(
      name: 'Aloe Vera',
      imageUrl: 'assets/images/aloe_vera.jpg',
      pollutantType: 'Formaldehyde, Benzene',
      price: 22.99,
      description: 'Medicinal properties, improves air quality.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Air Purifying Plants'),
        actions: [
          Consumer<CartProvider>(
            builder: (ctx, cart, child) =>
                Stack(
                  alignment: Alignment.center,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.shopping_cart),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const CheckoutScreen()),
                        );
                      },
                    ),
                    if (cart.itemCount > 0)
                      Positioned(
                        right: 8,
                        top: 8,
                        child: Container(
                          padding: const EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          constraints: const BoxConstraints(
                            minWidth: 16,
                            minHeight: 16,
                          ),
                          child: Text(
                            '${cart.itemCount}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                  ],
                ),
          ),
        ],
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.65,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemCount: plants.length,
        itemBuilder: (context, index) {
          return _buildPlantCard(plants[index], context);
        },
      ),
    );
  }

  Widget _buildPlantCard(Plant plant, BuildContext context) {
    return Card(
      elevation: 2,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 3,
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(15)),
              child: Image.asset(
                plant.imageUrl,
                fit: BoxFit.cover,
                width: double.infinity,
                errorBuilder: (context, error, stackTrace) {
                  print('Error loading image: $error');
                  return Container(
                    color: Colors.grey[300],
                    child: Center(
                      child: Icon(Icons.error),
                    ),
                  );
                },
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.all(6.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    plant.name,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    plant.pollutantType,
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.grey[600],
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '\$${plant.price.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          context.read<CartProvider>().addItem(plant);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('${plant.name} added to cart'),
                              duration: const Duration(seconds: 2),
                              action: SnackBarAction(
                                label: 'UNDO',
                                onPressed: () {
                                  context.read<CartProvider>().removeItem(
                                      plant.name);
                                },
                              ),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          padding: const EdgeInsets.symmetric(horizontal: 6),
                          minimumSize: const Size(0, 28),
                        ),
                        child: const Text(
                          'Add to Cart',
                          style: TextStyle(fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
} 