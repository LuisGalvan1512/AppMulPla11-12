import 'package:flutter/cupertino.dart';
import '../widgets/custom_card.dart';
import '../theme/app_theme.dart';

class Product {
  final String name;
  final String category;
  final double price;
  final int stock;
  final IconData icon;

  const Product({
    required this.name,
    required this.category,
    required this.price,
    required this.stock,
    required this.icon,
  });
}

class ProductsView extends StatefulWidget {
  const ProductsView({super.key});

  @override
  State<ProductsView> createState() => _ProductsViewState();
}

class _ProductsViewState extends State<ProductsView> {
  final List<Product> _allProducts = const [
    Product(
      name: 'iPhone 15 Pro Max',
      category: 'Smartphones',
      price: 4899.00,
      stock: 12,
      icon: CupertinoIcons.device_phone_portrait,
    ),
    Product(
      name: 'MacBook Pro 14" M3',
      category: 'Laptops',
      price: 7299.00,
      stock: 5,
      icon: CupertinoIcons.device_laptop,
    ),
    Product(
      name: 'iPad Pro 12.9" M2',
      category: 'Tablets',
      price: 4599.00,
      stock: 7,
      icon: CupertinoIcons.device_laptop,
    ),
    Product(
      name: 'Apple Watch Series 9',
      category: 'Wearables',
      price: 1899.00,
      stock: 15,
      icon: CupertinoIcons.clock,
    ),
    Product(
      name: 'AirPods Pro (2.ª gen)',
      category: 'Accesorios',
      price: 999.00,
      stock: 20,
      icon: CupertinoIcons.headphones,
    ),
    Product(
      name: 'Magic Keyboard',
      category: 'Accesorios',
      price: 450.00,
      stock: 2,
      icon: CupertinoIcons.keyboard,
    ),
  ];

  List<Product> _filteredProducts = [];
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _filteredProducts = _allProducts;
  }

  void _onSearchChanged(String query) {
    setState(() {
      _searchQuery = query;
      if (query.isEmpty) {
        _filteredProducts = _allProducts;
      } else {
        _filteredProducts = _allProducts
            .where((p) => p.name.toLowerCase().contains(query.toLowerCase()) ||
                          p.category.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppTheme.backgroundColor,
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Listado de Productos'),
      ),
      child: SafeArea(
        child: Column(
          children: [
            // Styled search bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
              child: CupertinoSearchTextField(
                placeholder: 'Buscar producto o categoría...',
                onChanged: _onSearchChanged,
                style: const TextStyle(color: AppTheme.textPrimaryColor),
                backgroundColor: const Color(0x99E5E5EA),
              ),
            ),
            
            // Scrollable list of products
            Expanded(
              child: _filteredProducts.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              CupertinoIcons.search,
                              size: 48,
                              color: AppTheme.textSecondaryColor,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'No se encontraron productos para "$_searchQuery"',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: AppTheme.textSecondaryColor,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  : ListView.builder(
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
                      itemCount: _filteredProducts.length,
                      itemBuilder: (context, index) {
                        final product = _filteredProducts[index];
                        final isLowStock = product.stock <= 3;
                        
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12.0),
                          child: CustomCard(
                            padding: const EdgeInsets.all(12.0),
                            onTap: () {
                              // Purely visual tap effect
                            },
                            child: Row(
                              children: [
                                // Rounded Box for product icon
                                Container(
                                  width: 52,
                                  height: 52,
                                  decoration: BoxDecoration(
                                    color: AppTheme.primaryColor.withAlpha(20),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Icon(
                                    product.icon,
                                    color: AppTheme.primaryColor,
                                    size: 26,
                                  ),
                                ),
                                const SizedBox(width: 14),
                                
                                // Details
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        product.name,
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: AppTheme.textPrimaryColor,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        product.category,
                                        style: const TextStyle(
                                          fontSize: 13,
                                          color: AppTheme.textSecondaryColor,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                
                                // Price & Stock Badge
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      'S/ ${product.price.toStringAsFixed(2)}',
                                      style: const TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                        color: AppTheme.primaryColor,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                      decoration: BoxDecoration(
                                        color: isLowStock 
                                            ? const Color(0xFFFFEBEA) // Soft red background
                                            : const Color(0xFFE8F5E9), // Soft green background
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Text(
                                        'Stock: ${product.stock}',
                                        style: TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w600,
                                          color: isLowStock 
                                              ? AppTheme.dangerColor
                                              : AppTheme.successColor,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                
                                // Chevron Forward Action Icon
                                const Padding(
                                  padding: EdgeInsets.only(left: 12.0),
                                  child: Icon(
                                    CupertinoIcons.chevron_forward,
                                    color: Color(0xFFC7C7CC),
                                    size: 16,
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
        ),
      ),
    );
  }
}
