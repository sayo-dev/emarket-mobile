import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/utils/snackbar_utils.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../shared/services/app_globals.dart';
import '../../../../shared/services/loading_service.dart';
import '../../../product/presentation/bloc/category_bloc.dart';
import '../bloc/add_product_bloc.dart';

class AddProductPage extends HookWidget {
  const AddProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    final nameController = useTextEditingController();
    final descriptionController = useTextEditingController();
    final priceController = useTextEditingController();

    final variantNameController = useTextEditingController();
    final variantSkuController = useTextEditingController();
    final variantPriceController = useTextEditingController();
    final variantStockController = useTextEditingController();

    final variants = useState<List<Map<String, dynamic>>>([]);
    final categories = useState<List<Map<String, dynamic>>>([]);
    final selectedCategoryId = useState<int?>(null);

    final themeMode = useValueListenable(sl<AppGlobals>().themeMode);
    final isDark = themeMode == ThemeMode.dark;
    final textColor = isDark ? AppColors.white : AppColors.accent;

    useEffect(() {
      context.read<CategoryBloc>().add(CategoryRequested());
      return null;
    }, []);

    void addVariant() {
      if (variantNameController.text.isEmpty ||
          variantSkuController.text.isEmpty) {
        AppSnackbar.error('Variant name and SKU are required');
        return;
      }
      variants.value = [
        ...variants.value,
        {
          'name': variantNameController.text,
          'sku': variantSkuController.text,
          'priceModifier': double.tryParse(variantPriceController.text) ?? 0.0,
          'stockQuantity': int.tryParse(variantStockController.text) ?? 0,
        },
      ];
      variantNameController.clear();
      variantSkuController.clear();
      variantPriceController.clear();
      variantStockController.clear();
    }

    void submitProduct() {
      if (nameController.text.isEmpty || priceController.text.isEmpty) {
        AppSnackbar.error('Name and price are required');
        return;
      }
      if (selectedCategoryId.value == null) {
        AppSnackbar.error('Please select a category');
        return;
      }
      if (variants.value.isEmpty) {
        AppSnackbar.error('At least one variant is required');
        return;
      }

      final request = {
        'name': nameController.text,
        'description': descriptionController.text,
        'basePrice': double.tryParse(priceController.text) ?? 0.0,
        'categoryId': selectedCategoryId.value,
        'variants': variants.value,
      };

      context.read<AddProductBloc>().add(AddProductSubmitted(request));
    }

    return MultiBlocListener(
      listeners: [
        BlocListener<CategoryBloc, CategoryState>(
          listener: (context, state) {
            if (state is CategoryLoaded) {
              categories.value = state.categories;
            } else if (state is CategoryError) {
              AppSnackbar.error('Failed to load categories: ${state.message}');
            }
          },
        ),
        BlocListener<AddProductBloc, AddProductState>(
          listener: (context, state) {
            if (state is AddProductLoading) {
              sl<LoadingService>().show();
            } else {
              sl<LoadingService>().hide();
            }

            if (state is AddProductSuccess) {
              AppSnackbar.success('Product created successfully');
              Navigator.pop(context, true);
            } else if (state is AddProductError) {
              AppSnackbar.error(state.message);
            }
          },
        ),
      ],
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: AppBar(
          forceMaterialTransparency: true,
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          leading: Navigator.canPop(context)
              ? IconButton(
                  icon: Icon(Icons.arrow_back, color: textColor),
                  onPressed: () => Navigator.pop(context),
                )
              : null,
          elevation: 0,
          title: Text(
            'Add Product',
            style: Inter.w6.copyWith(fontSize: 18.spMin, color: textColor),
          ),
        ),
        body: BlocBuilder<CategoryBloc, CategoryState>(
          builder: (context, categoryState) {
            return SingleChildScrollView(
              padding: EdgeInsets.all(16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionTitle(textColor, 'Product Details'),
                  SizedBox(height: 12.h),
                  CustomTextField(
                    label: 'Product Name',
                    hintText: 'Enter product name',
                    controller: nameController,
                  ),
                  SizedBox(height: 12.h),
                  CustomTextField(
                    label: 'Description',
                    hintText: 'Enter product description',
                    controller: descriptionController,
                  ),
                  SizedBox(height: 12.h),
                  CustomTextField(
                    label: 'Base Price',
                    hintText: 'Enter base price',
                    controller: priceController,
                  ),
                  SizedBox(height: 12.h),

                  // Category Dropdown
                  DropdownButtonFormField<int>(
                    value: selectedCategoryId.value,
                    dropdownColor: isDark
                        ? AppColors.darkSurface
                        : AppColors.white,
                    style: Inter.w5.copyWith(color: textColor),
                    decoration: InputDecoration(
                      labelText: 'Category',
                      labelStyle: Inter.w4.copyWith(
                        color: textColor.withOpacity(0.6),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.r),
                        borderSide: BorderSide(
                          color: textColor.withOpacity(0.2),
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.r),
                        borderSide: const BorderSide(color: AppColors.primary),
                      ),
                    ),
                    items: categories.value.map((cat) {
                      return DropdownMenuItem<int>(
                        value: cat['id'] as int,
                        child: Text(cat['name'] as String),
                      );
                    }).toList(),
                    onChanged: (value) {
                      selectedCategoryId.value = value;
                    },
                  ),

                  SizedBox(height: 24.h),
                  _buildSectionTitle(textColor, 'Add Variant (Required)'),
                  SizedBox(height: 12.h),
                  CustomTextField(
                    label: 'Variant Name',
                    hintText: 'Enter variant name',
                    controller: variantNameController,
                  ),
                  SizedBox(height: 12.h),
                  CustomTextField(
                    label: 'SKU',
                    hintText: 'Enter SKU',
                    controller: variantSkuController,
                  ),
                  SizedBox(height: 12.h),
                  CustomTextField(
                    label: 'Price Modifier',
                    hintText: 'Enter price modifier',
                    controller: variantPriceController,
                  ),
                  SizedBox(height: 12.h),
                  CustomTextField(
                    label: 'Stock Quantity',
                    hintText: 'Enter stock quantity',
                    controller: variantStockController,
                  ),
                  SizedBox(height: 12.h),
                  CustomButton(
                    text: 'Add Variant',
                    onPressed: addVariant,
                    backgroundColor: AppColors.primary.withOpacity(0.1),
                    textColor: AppColors.primary,
                  ),

                  SizedBox(height: 24.h),
                  _buildSectionTitle(textColor, 'Variants List'),
                  SizedBox(height: 12.h),
                  if (variants.value.isEmpty)
                    Text(
                      'No variants added yet.',
                      style: Inter.w5.copyWith(
                        color: textColor.withOpacity(0.5),
                      ),
                    )
                  else
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: variants.value.length,
                      itemBuilder: (context, index) {
                        final variant = variants.value[index];
                        return ListTile(
                          title: Text(
                            variant['name'],
                            style: Inter.w6.copyWith(color: textColor),
                          ),
                          subtitle: Text(
                            'SKU: ${variant['sku']} | Stock: ${variant['stockQuantity']}',
                            style: Inter.w4.copyWith(
                              color: textColor.withOpacity(0.6),
                            ),
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                '+₦${variant['priceModifier']}',
                                style: Inter.w7.copyWith(
                                  color: AppColors.primary,
                                ),
                              ),
                              PopupMenuButton<String>(
                                color: AppColors.white,
                                onSelected: (val) {
                                  if (val == 'edit') {
                                    _showEditVariantDialog(
                                      context,
                                      index,
                                      variant,
                                      variants,
                                    );
                                  } else if (val == 'delete') {
                                    final updated =
                                        List<Map<String, dynamic>>.from(
                                          variants.value,
                                        );
                                    updated.removeAt(index);
                                    variants.value = updated;
                                  }
                                },
                                itemBuilder: (context) => [
                                  const PopupMenuItem(
                                    value: 'edit',
                                    child: Text('Edit'),
                                  ),
                                  const PopupMenuItem(
                                    value: 'delete',
                                    child: Text(
                                      'Delete',
                                      style: TextStyle(color: Colors.red),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      },
                    ),

                  SizedBox(height: 40.h),
                  CustomButton(
                    text: 'Submit Product',
                    onPressed: submitProduct,
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  void _showEditVariantDialog(
    BuildContext context,
    int index,
    Map<String, dynamic> variant,
    ValueNotifier<List<Map<String, dynamic>>> variants,
  ) {
    final nameController = TextEditingController(text: variant['name']);
    final skuController = TextEditingController(text: variant['sku']);
    final priceController = TextEditingController(
      text: variant['priceModifier'].toString(),
    );
    final stockController = TextEditingController(
      text: variant['stockQuantity'].toString(),
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Variant'),
        backgroundColor: AppColors.white,
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomTextField(
                label: 'Variant Name',
                hintText: 'Enter variant name',
                controller: nameController,
              ),
              SizedBox(height: 12.h),
              CustomTextField(
                label: 'SKU',
                hintText: 'Enter SKU',
                controller: skuController,
              ),
              SizedBox(height: 12.h),
              CustomTextField(
                label: 'Price Modifier',
                hintText: 'Enter price modifier',
                controller: priceController,
              ),
              SizedBox(height: 12.h),
              CustomTextField(
                label: 'Stock Quantity',
                hintText: 'Enter stock quantity',
                controller: stockController,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              final updated = List<Map<String, dynamic>>.from(variants.value);
              updated[index] = {
                'name': nameController.text,
                'sku': skuController.text,
                'priceModifier': double.tryParse(priceController.text) ?? 0.0,
                'stockQuantity': int.tryParse(stockController.text) ?? 0,
              };
              variants.value = updated;
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(Color textColor, String title) {
    return Text(
      title,
      style: Inter.w7.copyWith(fontSize: 16.spMin, color: textColor),
    );
  }
}
