import 'package:flutter/material.dart';

void main() => runApp(const ShopBondhuApp());

class ShopBondhuApp extends StatelessWidget {
  const ShopBondhuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ShopBondhu',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF16834A)),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF7F8F7),
      ),
      home: const MarketplaceHome(),
    );
  }
}

class Product {
  const Product(this.name, this.category, this.price, this.emoji);
  final String name;
  final String category;
  final int price;
  final String emoji;
}

const products = <Product>[
  Product('স্মার্টফোন', 'ইলেকট্রনিক্স', 12500, '📱'),
  Product('স্টাইলিশ শার্ট', 'ফ্যাশন', 650, '👕'),
  Product('হোম ডেকোর', 'ঘর সাজানো', 950, '🏺'),
  Product('স্পোর্টস জুতা', 'ফ্যাশন', 1200, '👟'),
  Product('হেডফোন', 'ইলেকট্রনিক্স', 1450, '🎧'),
  Product('ব্যাকপ্যাক', 'ফ্যাশন', 1100, '🎒'),
];

class MarketplaceHome extends StatefulWidget {
  const MarketplaceHome({super.key});

  @override
  State<MarketplaceHome> createState() => _MarketplaceHomeState();
}

class _MarketplaceHomeState extends State<MarketplaceHome> {
  int _tab = 0;
  String _category = 'সব';
  String _query = '';
  final Set<String> _saved = {};
  final List<Product> _cart = [];

  List<Product> get _visibleProducts => products.where((p) {
        final categoryMatch = _category == 'সব' || p.category == _category;
        final queryMatch = p.name.toLowerCase().contains(_query.toLowerCase());
        return categoryMatch && queryMatch;
      }).toList();

  @override
  Widget build(BuildContext context) {
    final pages = [
      _homePage(),
      _savedPage(),
      _cartPage(),
      const SellerApplyPage(),
    ];
    return Scaffold(
      appBar: AppBar(
        title: const Text('ShopBondhu',
            style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF16834A))),
        actions: [
          IconButton(
            tooltip: 'কার্ট',
            onPressed: () => setState(() => _tab = 2),
            icon: Badge(
              label: Text('${_cart.length}'),
              isLabelVisible: _cart.isNotEmpty,
              child: const Icon(Icons.shopping_cart_outlined),
            ),
          ),
        ],
      ),
      body: pages[_tab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (value) => setState(() => _tab = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'হোম'),
          NavigationDestination(icon: Icon(Icons.favorite_border), label: 'পছন্দ'),
          NavigationDestination(icon: Icon(Icons.shopping_bag_outlined), label: 'কার্ট'),
          NavigationDestination(icon: Icon(Icons.storefront_outlined), label: 'বিক্রেতা'),
        ],
      ),
    );
  }

  Widget _homePage() => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            decoration: InputDecoration(
              hintText: 'পণ্য খুঁজুন...',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none),
            ),
            onChanged: (value) => setState(() => _query = value),
          ),
          const SizedBox(height: 18),
          const Text('ক্যাটাগরি', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Wrap(spacing: 8, children: ['সব', 'ইলেকট্রনিক্স', 'ফ্যাশন', 'ঘর সাজানো']
              .map((c) => ChoiceChip(
                    label: Text(c),
                    selected: _category == c,
                    onSelected: (_) => setState(() => _category = c),
                  )).toList()),
          const SizedBox(height: 20),
          const Text('জনপ্রিয় পণ্য', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _visibleProducts.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, childAspectRatio: .82, crossAxisSpacing: 12, mainAxisSpacing: 12),
            itemBuilder: (context, index) {
              final p = _visibleProducts[index];
              final isSaved = _saved.contains(p.name);
              return Card(
                clipBehavior: Clip.antiAlias,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Expanded(
                      child: Center(child: Text(p.emoji, style: const TextStyle(fontSize: 58))),
                    ),
                    Text(p.name, style: const TextStyle(fontWeight: FontWeight.w600)),
                    Text(p.category, style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
                    const SizedBox(height: 4),
                    Text('৳${p.price}', style: const TextStyle(
                        color: Color(0xFF16834A), fontSize: 17, fontWeight: FontWeight.bold)),
                    Row(children: [
                      IconButton(
                        visualDensity: VisualDensity.compact,
                        onPressed: () => setState(() {
                          isSaved ? _saved.remove(p.name) : _saved.add(p.name);
                        }),
                        icon: Icon(isSaved ? Icons.favorite : Icons.favorite_border,
                            color: isSaved ? Colors.red : null),
                      ),
                      const Spacer(),
                      IconButton(
                        tooltip: 'কার্টে যোগ করুন',
                        onPressed: () => setState(() => _cart.add(p)),
                        icon: const Icon(Icons.add_shopping_cart),
                      ),
                    ]),
                  ]),
                ),
              );
            },
          ),
        ],
      );

  Widget _savedPage() => _simpleProductList(
      'পছন্দের পণ্য', products.where((p) => _saved.contains(p.name)).toList());

  Widget _cartPage() => _simpleProductList('আপনার কার্ট', _cart,
      trailing: _cart.isEmpty
          ? null
          : FilledButton(
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => CheckoutPage(items: List.of(_cart)))),
              child: const Text('অর্ডার করতে এগিয়ে যান')));

  Widget _simpleProductList(String title, List<Product> items, {Widget? trailing}) =>
      ListView(padding: const EdgeInsets.all(16), children: [
        Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        if (items.isEmpty) const Text('এখনো কোনো পণ্য নেই।'),
        ...items.map((p) => Card(
              child: ListTile(
                leading: Text(p.emoji, style: const TextStyle(fontSize: 28)),
                title: Text(p.name),
                subtitle: Text('৳${p.price}'),
              ),
            )),
        if (trailing != null) trailing,
      ]);
}

class SellerApplyPage extends StatefulWidget {
  const SellerApplyPage({super.key});

  @override
  State<SellerApplyPage> createState() => _SellerApplyPageState();
}

class _SellerApplyPageState extends State<SellerApplyPage> {
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _shop = TextEditingController();
  bool _submitted = false;

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _shop.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(20), children: [
        const Text('বিক্রেতা হওয়ার আবেদন',
            style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text('আবেদন অ্যাডমিন অনুমোদন না করা পর্যন্ত পণ্য বিক্রি করা যাবে না।'),
        const SizedBox(height: 18),
        if (_submitted)
          const Card(child: Padding(
            padding: EdgeInsets.all(16),
            child: Text('আপনার আবেদন ডেমো হিসেবে জমা হয়েছে। বাস্তব অ্যাপে এটি সার্ভারে পাঠাতে হবে।'),
          )),
        TextField(controller: _name, decoration: const InputDecoration(labelText: 'আপনার নাম')),
        TextField(controller: _phone, keyboardType: TextInputType.phone,
            decoration: const InputDecoration(labelText: 'মোবাইল নম্বর')),
        TextField(controller: _shop, decoration: const InputDecoration(labelText: 'দোকানের নাম')),
        const SizedBox(height: 18),
        FilledButton(
          onPressed: () {
            if (_name.text.trim().isEmpty || _phone.text.trim().isEmpty ||
                _shop.text.trim().isEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('সব তথ্য পূরণ করুন।')));
              return;
            }
            setState(() => _submitted = true);
          },
          child: const Text('আবেদন জমা দিন'),
        ),
      ]);
}

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key, required this.items});
  final List<Product> items;

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  String _payment = 'ক্যাশ অন ডেলিভারি';
  final _address = TextEditingController();

  @override
  void dispose() {
    _address.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final total = widget.items.fold<int>(0, (sum, p) => sum + p.price);
    return Scaffold(
      appBar: AppBar(title: const Text('চেকআউট')),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        Text('মোট: ৳$total', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 18),
        TextField(controller: _address, maxLines: 3,
            decoration: const InputDecoration(labelText: 'সম্পূর্ণ ডেলিভারি ঠিকানা',
                border: OutlineInputBorder())),
        const SizedBox(height: 18),
        const Text('পেমেন্ট পদ্ধতি', style: TextStyle(fontWeight: FontWeight.bold)),
        ...['ক্যাশ অন ডেলিভারি', 'বিকাশ', 'নগদ'].map((method) => RadioListTile<String>(
              contentPadding: EdgeInsets.zero,
              title: Text(method),
              value: method,
              groupValue: _payment,
              onChanged: (v) => setState(() => _payment = v!),
            )),
        const SizedBox(height: 12),
        FilledButton(
          onPressed: () {
            if (_address.text.trim().isEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('ডেলিভারি ঠিকানা লিখুন।')));
              return;
            }
            showDialog<void>(
              context: context,
              builder: (_) => AlertDialog(
                title: const Text('ডেমো অর্ডার'),
                content: Text('পেমেন্ট: $_payment\\nমোট: ৳$total\\nবাস্তব অর্ডার ও পেমেন্টের জন্য backend এবং payment provider যুক্ত করতে হবে।'),
                actions: [TextButton(onPressed: () => Navigator.pop(context),
                    child: const Text('ঠিক আছে'))],
              ),
            );
          },
          child: const Text('অর্ডার নিশ্চিত করুন'),
        ),
      ]),
    );
  }
}
