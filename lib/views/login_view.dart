import 'package:flutter/cupertino.dart';
import '../routes/app_routes.dart';
import '../theme/app_theme.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final TextEditingController _userController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _userController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleLogin() {
    // Smooth transition to menu view
    Navigator.pushReplacementNamed(context, AppRoutes.menu);
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppTheme.backgroundColor,
      child: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 28.0),
            child: TweenAnimationBuilder<double>(
              tween: Tween<double>(begin: 0.0, end: 1.0),
              duration: const Duration(milliseconds: 700),
              curve: Curves.easeOutCubic,
              builder: (context, value, child) {
                return Opacity(
                  opacity: value,
                  child: Transform.translate(
                    offset: Offset(0.0, 25.0 * (1.0 - value)),
                    child: child,
                  ),
                );
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 20),
                  
                  // App Logo (Large & Gradient styled)
                  Center(
                    child: Container(
                      height: 108,
                      width: 108,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [AppTheme.primaryColor, Color(0xFF8E8DFF)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(26),
                        boxShadow: [
                          BoxShadow(
                            color: AppTheme.primaryColor.withAlpha(50),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: const Icon(
                        CupertinoIcons.square_stack_3d_up_fill,
                        color: CupertinoColors.white,
                        size: 58,
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),
                  
                  // App Name
                  const Text(
                    'Galvan App',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                      letterSpacing: -1.2,
                      color: AppTheme.textPrimaryColor,
                    ),
                  ),
                  const SizedBox(height: 10),
                  
                  // Short Desc
                  const Text(
                    'Laboratorio de Desarrollo Multiplataforma\nInterfaz minimalista inspirada en iOS',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      height: 1.4,
                      color: AppTheme.textSecondaryColor,
                    ),
                  ),
                  const SizedBox(height: 42),
                  
                  // Credentials Fields
                  CustomTextField(
                    controller: _userController,
                    placeholder: 'Usuario o Correo',
                    prefixIcon: CupertinoIcons.person_fill,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 16),
                  
                  CustomTextField(
                    controller: _passwordController,
                    placeholder: 'Contraseña',
                    prefixIcon: CupertinoIcons.lock_fill,
                    obscureText: true,
                  ),
                  const SizedBox(height: 32),
                  
                  // Entry Button
                  CustomButton(
                    text: 'Ingresar',
                    onPressed: _handleLogin,
                    icon: CupertinoIcons.arrow_right_circle_fill,
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
