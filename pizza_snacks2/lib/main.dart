import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

// Global list to store ordered items
List<String> orderedItems = [];

void main() {
  runApp(const PizzaAndSnacksApp());
}

class PizzaAndSnacksApp extends StatelessWidget {
  const PizzaAndSnacksApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Пицца и закуски',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.blue).copyWith(secondary: Colors.lightBlueAccent),
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Colors.lightBlueAccent,
          foregroundColor: Colors.white,
        ),
        snackBarTheme: const SnackBarThemeData(
          backgroundColor: Colors.blue,
          contentTextStyle: TextStyle(color: Colors.white),
        ),
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
          return <Widget>[
            SliverAppBar(
              floating: false,
              pinned: true,
                centerTitle: true,
                title: Text('Пицца и закуски'),
              bottom: TabBar(
                controller: _tabController,
                tabs: const [
                  Tab(text: 'Главная'),
                  Tab(text: 'Пицца'),
                  Tab(text: 'Паста'),
                  Tab(text: 'Магазины'),
                ],
                labelColor: Colors.white,
                unselectedLabelColor: Colors.white70,
                indicatorColor: Colors.lightBlueAccent,
              ),
              actions: [
                IconButton(
                  icon: const Icon(Icons.share),
                  tooltip: 'Поделиться',
                  onPressed: () {
                  SharePlus.instance.share(ShareParams(text: 'Пошли есть пиццу с Заноздра Даниилом'));
                  },
                ),
              ],
            ),
          ];
        },
        body: TabBarView(
          controller: _tabController,
          children: const [
            HomeTab(),
            PizzaTab(),
            PastaTab(),
            StoresTab(),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const OrderScreen()),
          );
        },
        tooltip: 'Сделать заказ',
        child: const Icon(Icons.add_shopping_cart),
      ),
    );
  }
}

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.network(
        'https://fruitbasket.limepack.com/blog/wp-content/uploads/2024/06/rustic-wooden-interior-in-pizzeria-restaurant.jpg',
        fit: BoxFit.cover),
        Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.6), 
                borderRadius: BorderRadius.circular(12), 
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Text(
                      'Пицца и закуски',
                      style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 16),
                    Flexible(
                      child: Text(
                        'С тех пор, как мы открыли свои двери в 2022 году, "Пицца и закуски" заработала репутацию одного из лучших ресторанов Пинского района.',
                        style: TextStyle(fontSize: 16),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
            ),
          ),
        ),
      ],
    );
  }
}

class PizzaTab extends StatelessWidget {
  const PizzaTab({super.key});

  final List<String> pizzas = const [
    'Диаволо',
    'Фунги',
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(8.0),
      itemCount: pizzas.length,
      itemBuilder: (context, index) {
        final itemName = pizzas[index];
        return Card(
          elevation: 2,
          margin: const EdgeInsets.symmetric(vertical: 4.0),
          child: ListTile(
            leading: const Icon(Icons.local_pizza, color: Colors.blue),
            title: Text(itemName),
            trailing: IconButton(
              icon: const Icon(Icons.add_shopping_cart),
              onPressed: () => _showOrderDialog(context, itemName),
            ),
          ),
        );
      },
    );
  }
}

class PastaTab extends StatelessWidget {
  const PastaTab({super.key});

  final List<String> pastas = const [
    'Спагетти фирменное',
    'Лазанья',
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(8.0),
      itemCount: pastas.length,
      itemBuilder: (context, index) {
        final itemName = pastas[index];
        return Card(
          elevation: 2,
          margin: const EdgeInsets.symmetric(vertical: 4.0),
          child: ListTile(
            leading: const Icon(Icons.restaurant_menu, color: Colors.blue),
            title: Text(itemName),
            trailing: IconButton(
              icon: const Icon(Icons.add_shopping_cart),
              onPressed: () => _showOrderDialog(context, itemName),
            ),
          ),
        );
      },
    );
  }
}

class StoresTab extends StatelessWidget {
  const StoresTab({super.key});

  final List<String> stores = const [
    'Пинск',
    'Галево',
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(8.0),
      itemCount: stores.length,
      itemBuilder: (context, index) {
        final itemName = stores[index];
        return Card(
          elevation: 2,
          margin: const EdgeInsets.symmetric(vertical: 4.0),
          child: ListTile(
            leading: const Icon(Icons.store, color: Colors.blue),
            title: Text(itemName),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.phone),
                  onPressed: () => _showCallDialog(context, itemName),
                ),
                IconButton(
                  icon: const Icon(Icons.add_shopping_cart),
                  onPressed: () => _showOrderDialog(context, itemName),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _orderController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _orderController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Сделать заказ'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Ваше имя',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _orderController,
              decoration: const InputDecoration(
                labelText: 'Ваш заказ',
                border: OutlineInputBorder(),
              ),
              maxLines: 5,
            ),
            const SizedBox(height: 16),
            if (orderedItems.isNotEmpty) ...[
              const Text('Добавленные items:', style: TextStyle(fontWeight: FontWeight.bold)),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: orderedItems.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(orderedItems[index]),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () {
                        setState(() {
                          orderedItems.removeAt(index);
                        });
                      },
                    ),
                  );
                },
              ),
            ],
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          if (_nameController.text.isNotEmpty && _orderController.text.isNotEmpty) {
            setState(() {
              orderedItems.clear();
            });
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: const Text('Заказ подтвержден!'),
                action: SnackBarAction(
                  label: 'Отменить',
                  onPressed: () {
                    // Logic to undo if needed
                  },
                ),
              ),
            );
            _nameController.clear();
            _orderController.clear();
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Заполните поля')),
            );
          }
        },
        child: const Icon(Icons.send),
      ),
    );
  }
}

void _showOrderDialog(BuildContext context, String item) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('Подтверждение заказа'),
      content: Text('Заказать $item?'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Отмена'),
        ),
        TextButton(
          onPressed: () {
            orderedItems.add(item);
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$item добавлено в заказ')));
          },
          child: const Text('Да'),
        ),
      ],
    ),
  );
}

void _showCallDialog(BuildContext context, String restaurant) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('Позвонить'),
      content: Text('Позвонить в $restaurant?\n(Имитация: номер +7-123-456-78-90)'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Отмена'),
        ),
        TextButton(
          onPressed: () {
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Звонок произведен')));
          },
          child: const Text('Да'),
        ),
      ],
    ),
  );
}