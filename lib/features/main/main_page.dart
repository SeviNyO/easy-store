import 'package:easy_store/core/service_locator.dart';
import 'package:easy_store/features/cart/presentation/cart_page.dart';
import 'package:easy_store/features/cart/presentation/cart_view_model.dart';
import 'package:easy_store/features/favorites/presentation/favorites_page.dart';
import 'package:easy_store/features/home/presentation/home_page.dart';
import 'package:easy_store/features/home/presentation/home_view_model.dart';
import 'package:flutter/material.dart';

class MainPage extends StatefulWidget {
  const new({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int selectedIndex = 0;
  late final HomeViewModel viewModel;
  late final CartViewModel cartViewModel;
  late final List<Widget> pages;

  @override
  void initState() {
    super.initState();
    viewModel = getIt<HomeViewModel>();
    // CARRITO (caso 5): quita CartPage, esta instancia y argumentos de Home/Favorites.
    cartViewModel = getIt<CartViewModel>();
    pages = [
      HomePage(viewModel: viewModel, cartViewModel: cartViewModel),
      FavoritesPage(viewModel: viewModel, cartViewModel: cartViewModel),
      CartPage(viewModel: cartViewModel),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Easy Store')),
      body: SafeArea(child: pages[selectedIndex]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (value) {
          setState(() {
            selectedIndex = value;
          });
        },
        destinations: [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_outline),
            selectedIcon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
          // CARRITO (caso 5): quita esta pestaña junto con CartPage en pages.
          NavigationDestination(
            icon: Icon(Icons.shopping_cart_outlined),
            selectedIcon: Icon(Icons.shopping_cart),
            label: 'Cart',
          ),
        ],
      ),
    );
  }
}
