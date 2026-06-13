import 'package:flutter/cupertino.dart';
import '../theme/app_theme.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppTheme.backgroundColor,
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Perfil'),
      ),
      child: SafeArea(
        child: ListView(
          physics: const BouncingScrollPhysics(),
          children: [
            const SizedBox(height: 24),
            
            // Premium circular avatar with initials & shadow
            Center(
              child: Column(
                children: [
                  Container(
                    width: 96,
                    height: 96,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [AppTheme.primaryColor, Color(0xFF8E8DFF)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.primaryColor.withAlpha(50),
                          blurRadius: 18,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: const Center(
                      child: Text(
                        'LG',
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          color: CupertinoColors.white,
                          letterSpacing: 1.0,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Luis Galvan',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textPrimaryColor,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'luis.galvan@email.com',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppTheme.textSecondaryColor,
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 18),
            
            // Personal Information list group
            CupertinoListSection.insetGrouped(
              backgroundColor: CupertinoColors.transparent,
              header: const Text(
                'INFORMACIÓN PERSONAL',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textSecondaryColor,
                  letterSpacing: 0.5,
                ),
              ),
              children: [
                CupertinoListTile(
                  title: const Text('Nombre'),
                  additionalInfo: const Text('Luis'),
                  leading: const Icon(
                    CupertinoIcons.person_fill,
                    color: AppTheme.primaryColor,
                    size: 20,
                  ),
                ),
                CupertinoListTile(
                  title: const Text('Apellido'),
                  additionalInfo: const Text('Galvan'),
                  leading: const Icon(
                    CupertinoIcons.person_fill,
                    color: AppTheme.primaryColor,
                    size: 20,
                  ),
                ),
                CupertinoListTile(
                  title: const Text('Fecha de nacimiento'),
                  additionalInfo: const Text('15/08/2000'),
                  leading: const Icon(
                    CupertinoIcons.calendar,
                    color: AppTheme.dangerColor,
                    size: 20,
                  ),
                ),
                CupertinoListTile(
                  title: const Text('Correo electrónico'),
                  additionalInfo: const Text('luis.galvan@email.com'),
                  leading: const Icon(
                    CupertinoIcons.mail_solid,
                    color: CupertinoColors.systemOrange,
                    size: 20,
                  ),
                ),
              ],
            ),
            
            // Academic details list group
            CupertinoListSection.insetGrouped(
              backgroundColor: CupertinoColors.transparent,
              header: const Text(
                'INFORMACIÓN DEL LABORATORIO',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textSecondaryColor,
                  letterSpacing: 0.5,
                ),
              ),
              children: const [
                CupertinoListTile(
                  title: Text('Curso'),
                  additionalInfo: Text('Aplicación Multiplataforma'),
                  leading: Icon(
                    CupertinoIcons.book_fill,
                    color: CupertinoColors.systemPurple,
                    size: 20,
                  ),
                ),
                CupertinoListTile(
                  title: Text('Semana'),
                  additionalInfo: Text('Semana 13'),
                  leading: Icon(
                    CupertinoIcons.square_grid_3x2_fill,
                    color: CupertinoColors.systemTeal,
                    size: 20,
                  ),
                ),
                CupertinoListTile(
                  title: Text('Ciclo'),
                  additionalInfo: Text('5° Ciclo'),
                  leading: Icon(
                    CupertinoIcons.clock_solid,
                    color: AppTheme.successColor,
                    size: 20,
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
