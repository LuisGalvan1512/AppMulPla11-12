import 'package:flutter/cupertino.dart';
import 'routes/app_routes.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const GalvanApp());
}

class GalvanApp extends StatelessWidget {
  const GalvanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      title: 'Galvan App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: AppRoutes.initial,
      routes: AppRoutes.getRoutes(),
    );
  }
}
