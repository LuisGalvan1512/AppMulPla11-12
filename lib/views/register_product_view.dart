import 'package:flutter/cupertino.dart';
import '../theme/app_theme.dart';
import '../widgets/custom_button.dart';

class RegisterProductView extends StatefulWidget {
  const RegisterProductView({super.key});

  @override
  State<RegisterProductView> createState() => _RegisterProductViewState();
}

class _RegisterProductViewState extends State<RegisterProductView> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _categoryController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _stockController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _categoryController.dispose();
    _priceController.dispose();
    _stockController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _showSuccessDialog() {
    showCupertinoDialog(
      context: context,
      builder: (BuildContext context) {
        return CupertinoAlertDialog(
          title: const Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                CupertinoIcons.check_mark_circled_solid,
                color: AppTheme.successColor,
                size: 44,
              ),
              SizedBox(height: 12),
              Text(
                'Registro Exitoso',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          content: const Padding(
            padding: EdgeInsets.only(top: 8.0),
            child: Text(
              'Producto registrado correctamente en el catálogo.',
              textAlign: TextAlign.center,
            ),
          ),
          actions: [
            CupertinoDialogAction(
              child: const Text('Entendido'),
              onPressed: () {
                Navigator.of(context).pop();
                // Clear fields visually
                _nameController.clear();
                _categoryController.clear();
                _priceController.clear();
                _stockController.clear();
                _descriptionController.clear();
              },
            ),
          ],
        );
      },
    );
  }

  Widget _buildFieldPrefix(IconData icon, String label) {
    return SizedBox(
      width: 110,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: AppTheme.primaryColor,
            size: 18,
          ),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.w500,
              color: AppTheme.textPrimaryColor,
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppTheme.backgroundColor,
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Registrar Producto'),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(vertical: 10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              CupertinoFormSection.insetGrouped(
                header: const Text(
                  'DETALLES DEL NUEVO PRODUCTO',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textSecondaryColor,
                    letterSpacing: 0.5,
                  ),
                ),
                backgroundColor: CupertinoColors.transparent,
                margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                children: [
                  // Nombre Row
                  CupertinoFormRow(
                    prefix: _buildFieldPrefix(CupertinoIcons.tag_fill, 'Nombre'),
                    child: CupertinoTextField(
                      controller: _nameController,
                      placeholder: 'Ej. iPhone 15 Pro',
                      placeholderStyle: const TextStyle(color: CupertinoColors.placeholderText, fontSize: 15),
                      style: const TextStyle(color: AppTheme.textPrimaryColor, fontSize: 15),
                      decoration: const BoxDecoration(), // Clean look inside CupertinoFormRow
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                  
                  // Categoría Row
                  CupertinoFormRow(
                    prefix: _buildFieldPrefix(CupertinoIcons.square_grid_2x2_fill, 'Categoría'),
                    child: CupertinoTextField(
                      controller: _categoryController,
                      placeholder: 'Ej. Smartphones',
                      placeholderStyle: const TextStyle(color: CupertinoColors.placeholderText, fontSize: 15),
                      style: const TextStyle(color: AppTheme.textPrimaryColor, fontSize: 15),
                      decoration: const BoxDecoration(),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                  
                  // Precio Row
                  CupertinoFormRow(
                    prefix: _buildFieldPrefix(CupertinoIcons.money_dollar_circle_fill, 'Precio'),
                    child: CupertinoTextField(
                      controller: _priceController,
                      placeholder: 'S/ 0.00',
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      placeholderStyle: const TextStyle(color: CupertinoColors.placeholderText, fontSize: 15),
                      style: const TextStyle(color: AppTheme.textPrimaryColor, fontSize: 15),
                      decoration: const BoxDecoration(),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                  
                  // Stock Row
                  CupertinoFormRow(
                    prefix: _buildFieldPrefix(CupertinoIcons.archivebox_fill, 'Stock'),
                    child: CupertinoTextField(
                      controller: _stockController,
                      placeholder: 'Cantidad',
                      keyboardType: TextInputType.number,
                      placeholderStyle: const TextStyle(color: CupertinoColors.placeholderText, fontSize: 15),
                      style: const TextStyle(color: AppTheme.textPrimaryColor, fontSize: 15),
                      decoration: const BoxDecoration(),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                  
                  // Detalle Row
                  CupertinoFormRow(
                    prefix: _buildFieldPrefix(CupertinoIcons.doc_text_fill, 'Detalle'),
                    child: CupertinoTextField(
                      controller: _descriptionController,
                      placeholder: 'Especificaciones del producto...',
                      maxLines: 3,
                      placeholderStyle: const TextStyle(color: CupertinoColors.placeholderText, fontSize: 15),
                      style: const TextStyle(color: AppTheme.textPrimaryColor, fontSize: 15),
                      decoration: const BoxDecoration(),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 24),
              
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: CustomButton(
                  text: 'Guardar Producto',
                  onPressed: _showSuccessDialog,
                  icon: CupertinoIcons.checkmark_seal_fill,
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
