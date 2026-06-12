import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../models/item.dart';
import '../models/category.dart';
import '../providers/items_provider.dart';
import '../theme/app_theme.dart';

class PostItemScreen extends StatefulWidget {
  const PostItemScreen({super.key});

  @override
  State<PostItemScreen> createState() => _PostItemScreenState();
}

class _PostItemScreenState extends State<PostItemScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  final _locationController = TextEditingController();
  final _contactController = TextEditingController();
  final _nameController = TextEditingController();

  String _selectedCategory = 'furniture';
  ItemCondition _selectedCondition = ItemCondition.good;

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    _locationController.dispose();
    _contactController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('عرض شيء بلاش'),
        leading: IconButton(
          icon: const Icon(Icons.close_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            _buildSectionHeader('معلومات الشيء', Icons.info_rounded),
            const SizedBox(height: 12),
            _buildTextField(
              controller: _titleController,
              label: 'اسم الشيء',
              hint: 'مثلاً: كنبة، تلفزيون، ملابس...',
              icon: Icons.label_rounded,
              validator: (v) => v!.isEmpty ? 'لازم تكتب اسم الشيء' : null,
            ),
            const SizedBox(height: 16),
            _buildTextField(
              controller: _descController,
              label: 'الوصف',
              hint: 'وصف الشيء، حالته، ليش تعطيه...',
              icon: Icons.description_rounded,
              maxLines: 3,
              validator: (v) => v!.isEmpty ? 'أكتب وصف للشيء' : null,
            ),
            const SizedBox(height: 20),
            _buildSectionHeader('الفئة', Icons.category_rounded),
            const SizedBox(height: 12),
            _buildCategorySelector(),
            const SizedBox(height: 20),
            _buildSectionHeader('حالة الشيء', Icons.star_rounded),
            const SizedBox(height: 12),
            _buildConditionSelector(),
            const SizedBox(height: 20),
            _buildSectionHeader('معلومات التواصل', Icons.contact_phone_rounded),
            const SizedBox(height: 12),
            _buildTextField(
              controller: _nameController,
              label: 'اسمك',
              hint: 'اسمك أو لقبك',
              icon: Icons.person_rounded,
              validator: (v) => v!.isEmpty ? 'أكتب اسمك' : null,
            ),
            const SizedBox(height: 16),
            _buildTextField(
              controller: _locationController,
              label: 'موقعك',
              hint: 'مثلاً: طرابلس - عين زارة',
              icon: Icons.location_on_rounded,
              validator: (v) => v!.isEmpty ? 'أكتب موقعك' : null,
            ),
            const SizedBox(height: 16),
            _buildTextField(
              controller: _contactController,
              label: 'رقم هاتفك',
              hint: '09XXXXXXXX',
              icon: Icons.phone_rounded,
              keyboardType: TextInputType.phone,
              validator: (v) => v!.isEmpty ? 'أكتب رقمك' : null,
            ),
            const SizedBox(height: 32),
            _buildSubmitButton(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: AppTheme.primary, size: 20),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(
            fontFamily: 'Cairo',
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppTheme.textPrimary,
          ),
        ),
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    int maxLines = 1,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      textDirection: TextDirection.rtl,
      maxLines: maxLines,
      keyboardType: keyboardType,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon, color: AppTheme.primary),
      ),
    );
  }

  Widget _buildCategorySelector() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: categories.where((c) => c.id != 'all').map((cat) {
        final isSelected = _selectedCategory == cat.id;
        return GestureDetector(
          onTap: () => setState(() => _selectedCategory = cat.id),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: isSelected ? cat.color : Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: isSelected ? cat.color : Colors.grey.shade300),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(cat.icon, size: 16, color: isSelected ? Colors.white : cat.color),
                const SizedBox(width: 6),
                Text(
                  cat.name,
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: isSelected ? Colors.white : Colors.grey.shade700,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildConditionSelector() {
    return Row(
      children: ItemCondition.values.map((condition) {
        final isSelected = _selectedCondition == condition;
        return Expanded(
          child: GestureDetector(
            onTap: () => setState(() => _selectedCondition = condition),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: isSelected ? AppTheme.primary : Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: isSelected ? AppTheme.primary : Colors.grey.shade300,
                ),
              ),
              child: Text(
                condition.arabicLabel,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: isSelected ? Colors.white : Colors.grey.shade700,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildSubmitButton() {
    return SizedBox(
      height: 52,
      child: ElevatedButton.icon(
        onPressed: _submitItem,
        icon: const Icon(Icons.send_rounded),
        label: const Text('انشر العرض'),
      ),
    );
  }

  void _submitItem() {
    if (!_formKey.currentState!.validate()) return;

    final item = Item(
      id: const Uuid().v4(),
      title: _titleController.text.trim(),
      description: _descController.text.trim(),
      category: _selectedCategory,
      location: _locationController.text.trim(),
      contactInfo: _contactController.text.trim(),
      postedBy: _nameController.text.trim(),
      postedAt: DateTime.now(),
      condition: _selectedCondition,
    );

    context.read<ItemsProvider>().addItem(item);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'تم نشر العرض بنجاح! 🎉',
          style: TextStyle(fontFamily: 'Cairo'),
          textDirection: TextDirection.rtl,
        ),
        backgroundColor: AppTheme.primary,
      ),
    );

    Navigator.pop(context);
  }
}
