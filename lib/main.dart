

import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const VeyraApp());
}

const Color navy = Color(0xFF172B4D);
const Color ivory = Color(0xFFFAF7F0);

class VeyraApp extends StatelessWidget {
  const VeyraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'VÉYRA',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: ivory,
        colorScheme: ColorScheme.fromSeed(seedColor: navy),
      ),
      home: const MenuPage(),
    );
  }
}

class Drink {
  final String name;
  final String emoji;
  final String description;
  final double price;
  final String image;

  const Drink(
    this.name,
    this.emoji,
    this.description,
    this.price,
    this.image,
  );
}

class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
 final List<Drink> drinks = [
 Drink('Watermelon Mojito', '🍉', 'Fresh watermelon', 2.000, 'lib/images/watermelon_mojito.jpeg'),
Drink('Passion Mojito', '🍊', 'Passion fruit pulp', 2.000, 'lib/images/passion_mojito.jpeg'),
Drink('Strawberry Mojito', '🍓', 'Fresh strawberries', 2.000, 'lib/images/strawberry_mojito.jpeg'),
Drink('Blue Curaçao', '🫐', 'Blue curaçao syrup', 2.000, 'lib/images/blue_curacao_mojito.jpeg'),
];

  final List<int> quantities = [0, 0, 0, 0];

  int get totalItems =>
      quantities.fold(0, (total, quantity) => total + quantity);
double get totalPrice {
  double total = 0;
  for (int i = 0; i < drinks.length; i++) {
    total += drinks[i].price * quantities[i];
  }
  return total;
}
  void changeQuantity(int index, int amount) {
    setState(() {
      final next = quantities[index] + amount;
      if (next >= 0) {
        quantities[index] = next;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(22),
          children: [
            const SizedBox(height: 14),

            const Text(
              'VÉYRA',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 38,
                fontWeight: FontWeight.bold,
                letterSpacing: 7,
                color: navy,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'A little refreshment, made with love.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: navy,
              ),
            ),

            const SizedBox(height: 35),

            const Text(
              'OUR MENU',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                letterSpacing: 3,
                color: navy,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Something fresh for you.',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.w600,
                color: navy,
              ),
            ),

            const SizedBox(height: 22),

            for (int i = 0; i < drinks.length; i++)
              drinkCard(i),
          ],
        ),
      ),

      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(22, 8, 22, 16),
          child: FilledButton(
            onPressed: totalItems > 0
                ?null  
                : () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CartPage(
                          drinks: drinks,
                          quantities: quantities,
                          totalPrice: totalPrice,
                        ),
                      ),
                    );
                  },
            style: FilledButton.styleFrom(
              backgroundColor: navy,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.all(17),
            ),
            child: Text('MY BAG  •  $totalItems DRINKS'),
          ),
        ),
      ),
    );
  }

  Widget drinkCard(int index) {
    final drink = drinks[index];

    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE8E2D7)),
      ),
      child: Row(
        children: [
          Container(
            width: 72,
            height: 85,
            decoration: BoxDecoration(
              color: ivory,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Center(
             child: ClipRRect(
  borderRadius: BorderRadius.circular(16),
  child: Image.asset(
    drink.image,
    width: 72,
    height: 85,
    fit: BoxFit.cover,
  ),
),
            ),
          ),

          const SizedBox(width: 13),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  drink.name,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: navy,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  drink.description,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.black54,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  '16 oz',
                  style: TextStyle(
                    fontSize: 12,
                    color: navy,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),

          Column(
            children: [
              IconButton(
                onPressed: () => changeQuantity(index, 1),
                icon: const Icon(Icons.add_circle_outline),
                color: navy,
              ),
              Text(
                '${quantities[index]}',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: navy,
                ),
              ),
              IconButton(
                onPressed: () => changeQuantity(index, -1),
                icon: const Icon(Icons.remove_circle_outline),
                color: navy,
              ),
            ],
          ),
        ],
      ),
    );
  }
}


class CartPage extends StatelessWidget {
  final List<Drink> drinks;
  final List<int> quantities;
  final double totalPrice;

  const CartPage({
    super.key,
    required this.drinks,
    required this.quantities,
    required this.totalPrice,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ivory,
      appBar: AppBar(
        backgroundColor: ivory,
        foregroundColor: navy,
        title: const Text('MY BAG'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(22),
        children: [
          const Text(
            'Your order',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: navy,
            ),
          ),
          const SizedBox(height: 18),

          for (int i = 0; i < drinks.length; i++)
            if (quantities[i] > 0)
              Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            drinks[i].name,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: navy,
                            ),
                          ),
                          Text(
                            '${quantities[i]} × ${drinks[i].price.toStringAsFixed(3)} OMR',
                          ),
                        ],
                      ),
                    ),
                    Text(
                      '${(drinks[i].price * quantities[i]).toStringAsFixed(3)} OMR',
                    ),
                  ],
                ),
              ),

          const SizedBox(height: 20),
          Text(
            'TOTAL: ${totalPrice.toStringAsFixed(3)} OMR',
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: navy,
            ),
          ),
        ],
      ),
    );
  }
}

