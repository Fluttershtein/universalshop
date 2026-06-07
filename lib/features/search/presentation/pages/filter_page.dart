import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_text_styles.dart';

class FilterPage extends StatefulWidget {
  const FilterPage({super.key});

  @override
  State<FilterPage> createState() => _FilterPageState();
}

class _FilterPageState extends State<FilterPage> {
  String _selectedGender = AppStrings.all;
  final List<String> _selectedBrands = ['Puma'];
  RangeValues _priceRange = const RangeValues(16, 543);
  final List<String> _selectedColors = ['Black'];

  final List<String> _genders = [
    AppStrings.all,
    AppStrings.men,
    AppStrings.women,
  ];

  final List<String> _brands = [
    'Adidas',
    'Puma',
    'CR7',
    'Nike',
    'Yeezy',
    'Supreme',
  ];

  final List<String> _colors = [
    'White',
    'Black',
    'Grey',
    'Yellow',
    'Red',
    'Green',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightBg,
      appBar: AppBar(
        backgroundColor: AppColors.lightBg,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => context.pop(),
          child: Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.lightSurface,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: const Icon(
              Icons.arrow_back_ios_new,
              color: AppColors.textDark,
              size: 18,
            ),
          ),
        ),
        title: Text(
          AppStrings.filter,
          style: AppTextStyles.heading3.copyWith(
            color: AppColors.textDark,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                _buildSectionTitle(AppStrings.gender),
                const SizedBox(height: 12),
                _buildChipGroup(
                  items: _genders,
                  selectedItems: [_selectedGender],
                  onTap: (item) => setState(() => _selectedGender = item),
                ),
                const SizedBox(height: 24),
                _buildSectionTitle(AppStrings.brand),
                const SizedBox(height: 12),
                _buildChipGroup(
                  items: _brands,
                  selectedItems: _selectedBrands,
                  onTap: (item) {
                    setState(() {
                      if (_selectedBrands.contains(item)) {
                        _selectedBrands.remove(item);
                      } else {
                        _selectedBrands.add(item);
                      }
                    });
                  },
                ),
                const SizedBox(height: 24),
                _buildSectionTitle(AppStrings.priceRange),
                const SizedBox(height: 12),
                _buildPriceRange(),
                const SizedBox(height: 24),
                _buildSectionTitle(AppStrings.color),
                const SizedBox(height: 12),
                _buildChipGroup(
                  items: _colors,
                  selectedItems: _selectedColors,
                  onTap: (item) {
                    setState(() {
                      if (_selectedColors.contains(item)) {
                        _selectedColors.remove(item);
                      } else {
                        _selectedColors.add(item);
                      }
                    });
                  },
                ),
                const SizedBox(height: 24),
                _buildAnotherOption(),
                const SizedBox(height: 100),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.lightBg,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 10,
                  offset: const Offset(0, -4),
                ),
              ],
            ),
            child: ElevatedButton(
              onPressed: () => context.pop(), // ✅ SearchBloc olib tashlandi
              child: Text(
                AppStrings.applyFilter,
                style: AppTextStyles.buttonText,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(title, style: AppTextStyles.heading3);
  }

  Widget _buildChipGroup({
    required List<String> items,
    required List<String> selectedItems,
    required ValueChanged<String> onTap,
  }) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: items.map((item) {
        final isSelected = selectedItems.contains(item);
        return GestureDetector(
          onTap: () => onTap(item),
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 10,
            ),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.primary : AppColors.lightSurface,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 4,
                ),
              ],
            ),
            child: Text(
              item,
              style: AppTextStyles.bodyMedium.copyWith(
                color: isSelected ? Colors.white : AppColors.textDark,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildPriceRange() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '\$${_priceRange.start.toInt()}',
              style: AppTextStyles.bodyMedium,
            ),
            Text(
              '\$${_priceRange.end.toInt()}',
              style: AppTextStyles.bodyMedium,
            ),
          ],
        ),
        SliderTheme(
          data: SliderThemeData(
            activeTrackColor: AppColors.primary,
            inactiveTrackColor: AppColors.lightCard,
            thumbColor: AppColors.primary,
            overlayColor: AppColors.primary.withOpacity(0.2),
            trackHeight: 4,
          ),
          child: RangeSlider(
            values: _priceRange,
            min: 0,
            max: 1000,
            onChanged: (values) => setState(() => _priceRange = values),
          ),
        ),
      ],
    );
  }

  Widget _buildAnotherOption() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.lightSurface,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            AppStrings.anotherOption,
            style: AppTextStyles.bodyMedium,
          ),
          const Icon(
            Icons.arrow_forward_ios,
            color: AppColors.textGrey,
            size: 16,
          ),
        ],
      ),
    );
  }
}