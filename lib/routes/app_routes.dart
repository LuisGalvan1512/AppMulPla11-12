import 'package:flutter/cupertino.dart';
import '../views/login_view.dart';
import '../views/menu_view.dart';
import '../views/register_product_view.dart';
import '../views/products_view.dart';
import '../views/profile_view.dart';

class AppRoutes {
  static const String initial = '/';
  static const String login = 'login';
  static const String menu = 'menu';
  static const String registrar = 'registrar';
  static const String productos = 'productos';
  static const String perfil = 'perfil';

  static Map<String, WidgetBuilder> getRoutes() {
    return {
      initial: (context) => const LoginView(),
      login: (context) => const LoginView(),
      menu: (context) => const MenuView(),
      registrar: (context) => const RegisterProductView(),
      productos: (context) => const ProductsView(),
      perfil: (context) => const ProfileView(),
    };
  }
}
