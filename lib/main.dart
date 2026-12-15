

import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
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
            onPressed: totalItems == 0
    ? null   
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



class CartPage extends StatefulWidget {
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
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  bool isDelivery = false;

  final TextEditingController phoneController =
      TextEditingController();

  final TextEditingController addressController =
      TextEditingController();

  double get finalTotal =>
      widget.totalPrice + (isDelivery ? 2.000 : 0.000);

  Future<void> sendWhatsAppOrder() async {
    const whatsappNumber = '96876876641';

    final orderLines = <String>[];

    for (int i = 0; i < widget.drinks.length; i++) {
      if (widget.quantities[i] > 0) {
        orderLines.add(
          '${widget.quantities[i]} x ${widget.drinks[i].name}',
        );
      }
    }

    final message = '''
Hello VÉYRA! I'd like to place an order.

ORDER:
${orderLines.join('\n')}

Order type: ${isDelivery ? 'Delivery' : 'Pickup'}
${isDelivery ? 'Address: ${addressController.text}' : ''}

Phone: ${phoneController.text}

Drinks: ${widget.totalPrice.toStringAsFixed(3)} OMR
Delivery: ${isDelivery ? '2.000' : '0.000'} OMR
TOTAL: ${finalTotal.toStringAsFixed(3)} OMR

Payment: Cash

Thank you!
''';

    final url = Uri.parse(
  'https://api.whatsapp.com/send?phone=$whatsappNumber&text=${Uri.encodeComponent(message)}',
);

final opened = await launchUrl(
  url,
  mode: LaunchMode.platformDefault,
);

if (!opened && mounted) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text('Could not open WhatsApp. Please try again.'),
    ),
  );
}
  }

  @override
  void dispose() {
    phoneController.dispose();
    addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ivory,
      appBar: AppBar(
        backgroundColor: ivory,
        foregroundColor: navy,
        title: const Text('CHECKOUT'),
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

          for (int i = 0; i < widget.drinks.length; i++)
            if (widget.quantities[i] > 0)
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
                      child: Text(
                        '${widget.quantities[i]} × ${widget.drinks[i].name}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: navy,
                        ),
                      ),
                    ),
                    Text(
                      '${(widget.drinks[i].price * widget.quantities[i]).toStringAsFixed(3)} OMR',
                    ),
                  ],
                ),
              ),

          const SizedBox(height: 20),

          const Text(
            'How would you like to receive your order?',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: navy,
            ),
          ),

          RadioListTile<bool>(
            title: const Text('Pickup — Free'),
            value: false,
            groupValue: isDelivery,
            activeColor: navy,
            onChanged: (value) {
              setState(() => isDelivery = value!);
            },
          ),

          RadioListTile<bool>(
            title: const Text('Delivery — 2.000 OMR'),
            value: true,
            groupValue: isDelivery,
            activeColor: navy,
            onChanged: (value) {
              setState(() => isDelivery = value!);
            },
          ),

          if (isDelivery) ...[
            const SizedBox(height: 12),
            const Text(
              'Delivery address',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: navy,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: addressController,
              decoration: InputDecoration(
                hintText: 'Enter your delivery address',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],

          const SizedBox(height: 22),

          const Text(
            'Your phone number',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: navy,
            ),
          ),
          const SizedBox(height: 8),

          TextField(
            controller: phoneController,
            keyboardType: TextInputType.phone,
            decoration: InputDecoration(
              hintText: 'Enter your phone number',
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            'Payment method',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: navy,
            ),
          ),
          const SizedBox(height: 8),
          const Text('Cash on pickup / cash on delivery'),

          const SizedBox(height: 24),

          Text(
            'Drinks: ${widget.totalPrice.toStringAsFixed(3)} OMR',
          ),
          Text(
            'Delivery: ${isDelivery ? "2.000" : "0.000"} OMR',
          ),
          const Divider(),

          Text(
            'TOTAL: ${finalTotal.toStringAsFixed(3)} OMR',
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: navy,
            ),
                      ),

          const SizedBox(height: 25),

          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () async {
                if (phoneController.text.trim().isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Please enter your phone number'),
                    ),
                  );
                  return;
                }

                if (isDelivery &&
                    addressController.text.trim().isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Please enter your delivery address'),
                    ),
                  );
                  return;
                }

                await sendWhatsAppOrder();
              },
              style: FilledButton.styleFrom(
                backgroundColor: navy,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(18),
              ),
              child: const Text('PLACE ORDER'),
            ),
          ),

        ],
      ),
);
  }
}


