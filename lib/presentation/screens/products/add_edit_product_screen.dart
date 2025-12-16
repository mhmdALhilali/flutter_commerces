import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../../controllers/product_controller.dart';
import '../../../data/models/product_model.dart';
import '../../../core/constants/app_constants.dart';
import '../../widgets/custom_text_field.dart';

class AddEditProductScreen extends StatefulWidget {
  const AddEditProductScreen({super.key});

  @override
  State<AddEditProductScreen> createState() => _AddEditProductScreenState();
}

class _AddEditProductScreenState extends State<AddEditProductScreen> {
  final _formKey = GlobalKey<FormState>();
  
  // Controllers
  final _nameController = TextEditingController();
  final _priceController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _stockController = TextEditingController();
  final _imageController = TextEditingController(); // For URL input
  
  String _selectedCategory = AppConstants.defaultCategories.first;
  // File? _selectedImageFile; // For local image picking
  
  // Logic to handle edit mode
  bool _isEditMode = false;
  late int _productId;
  
  @override
  void initState() {
    super.initState();
    final args = Get.arguments;
    if (args is Product) {
      _isEditMode = true;
      _productId = args.id;
      _nameController.text = args.name;
      _priceController.text = args.price.toString();
      _descriptionController.text = args.description;
      _stockController.text = args.stock.toString();
      _selectedCategory = args.category;
      if (args.imageUrl != null) {
        _imageController.text = args.imageUrl!;
      }
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    _descriptionController.dispose();
    _stockController.dispose();
    _imageController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    // Implement image picker here if needed
    // final picker = ImagePicker();
    // final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    // if (pickedFile != null) {
    //   setState(() {
    //     _selectedImageFile = File(pickedFile.path);
    //     _imageController.text = pickedFile.path; // Or upload and get URL
    //   });
    // }
    Get.snackbar('ملاحظة', 'خاصية رفع الصور من المعرض ستضاف قريباً، يرجى استخدام رابط مباشر حالياً');
  }

  void _saveProduct() {
    if (_formKey.currentState!.validate()) {
      final name = _nameController.text.trim();
      final price = double.parse(_priceController.text.trim());
      final description = _descriptionController.text.trim();
      final stock = int.parse(_stockController.text.trim());
      final imageUrl = _imageController.text.trim();

      final productController = Get.find<ProductController>();

      if (_isEditMode) {
        final updatedProduct = Product(
          id: _productId,
          name: name,
          description: description,
          price: price,
          category: _selectedCategory,
          stock: stock,
          imageUrl: imageUrl.isNotEmpty ? imageUrl : null,
          createdAt: DateTime.now(), // timestamp handled in repo for updates usually, but model requires it
        );
        productController.updateProduct(updatedProduct);
      } else {
        final newProduct = Product(
          name: name,
          description: description,
          price: price,
          category: _selectedCategory,
          stock: stock,
          imageUrl: imageUrl.isNotEmpty ? imageUrl : null,
          createdAt: DateTime.now(),
        );
        productController.addProduct(newProduct);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditMode ? 'تعديل منتج' : 'إضافة منتج جديد'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Image Picker Section (Simplified)
              GestureDetector(
                onTap: _pickImage,
                child: Container(
                  height: 150,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey[400]!),
                  ),
                  child: _imageController.text.isNotEmpty
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: _imageController.text.startsWith('http')
                             ? Image.network(_imageController.text, fit: BoxFit.cover)
                             : const Center(child: Icon(Icons.image, size: 50)),
                        )
                      : Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Icon(Icons.add_a_photo, size: 40, color: Colors.grey),
                            SizedBox(height: 8),
                            Text('اضغط لإضافة صورة (اختياري)'),
                          ],
                        ),
                ),
              ),
              const SizedBox(height: 16),
              
              CustomTextField(
                label: 'رابط الصورة (URL)',
                hint: 'https://example.com/image.jpg',
                controller: _imageController,
                suffixIcon: const Icon(Icons.link),
                // onChanged to preview?
              ),
              
              const SizedBox(height: 16),
              
              CustomTextField(
                label: 'اسم المنتج',
                hint: 'مثال: ايفون 15 برو',
                controller: _nameController,
                validator: (val) => val == null || val.isEmpty ? 'مطلوب' : null,
              ),
              const SizedBox(height: 16),
              
              Row(
                children: [
                  Expanded(
                    child: CustomTextField(
                      label: 'السعر',
                      hint: '0.00',
                      controller: _priceController,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      suffixIcon: const Padding(padding: EdgeInsets.all(12), child: Text('ر.س')),
                      validator: (val) {
                         if (val == null || val.isEmpty) return 'مطلوب';
                         if (double.tryParse(val) == null) return 'غير صالح';
                         return null;
                      },
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: CustomTextField(
                      label: 'الكمية',
                      hint: '0',
                      controller: _stockController,
                      keyboardType: TextInputType.number,
                      validator: (val) {
                         if (val == null || val.isEmpty) return 'مطلوب';
                         if (int.tryParse(val) == null) return 'غير صالح';
                         return null;
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              
              // Category Dropdown
              DropdownButtonFormField<String>(
                value: _selectedCategory,
                decoration: InputDecoration(
                  labelText: 'الفئة',
                  filled: true,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
                items: AppConstants.defaultCategories.map((c) {
                  return DropdownMenuItem(value: c, child: Text(c));
                }).toList(),
                onChanged: (val) {
                  if (val != null) setState(() => _selectedCategory = val);
                },
              ),
              
              const SizedBox(height: 16),
              
              CustomTextField(
                label: 'الوصف',
                hint: 'اكتب وصفاً تفصيلياً للمنتج...',
                controller: _descriptionController,
                maxLines: 4,
                validator: (val) => val == null || val.isEmpty ? 'مطلوب' : null,
              ),
              
              const SizedBox(height: 24),
              
              SizedBox(
                height: 50,
                child: ElevatedButton(
                  onPressed: _saveProduct,
                  child: Text(_isEditMode ? 'حفظ التعديلات' : 'إضافة المنتج'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
