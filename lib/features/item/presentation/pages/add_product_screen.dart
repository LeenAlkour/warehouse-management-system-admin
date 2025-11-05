import 'dart:developer';
import 'dart:io';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/strings/colors.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../core/widgets/responsive_padding.dart';
import '../../../../core/widgets/responsive_sized_box.dart';
import '../../../suppliers/data/models/supplier_model.dart';
import '../../../suppliers/domain/entities/supplier.dart';
import '../../../suppliers/presentation/bloc/supplier/supplier_bloc.dart';
import '../../../suppliers/presentation/bloc/supplier/supplier_event.dart';
import '../../../suppliers/presentation/bloc/supplier/supplier_state.dart';
import '../../data/models/unit_model.dart';
import '../../domain/entities/item_entity.dart';
import '../bloc/base_unit/unit_bloc.dart';
import '../bloc/base_unit/unit_event.dart';
import '../bloc/base_unit/unit_state.dart';
import '../bloc/category_bloc/cat_block.dart';
import '../bloc/category_bloc/cat_event.dart';
import '../bloc/category_bloc/category_list_model.dart';
import '../bloc/category_bloc/category_state.dart';
import '../bloc/item_bloc/add_delete_update_item_bloc/add_delete_update_item_bloc.dart';
import '../bloc/item_bloc/add_delete_update_item_bloc/add_delete_update_item_event.dart';
import '../bloc/item_bloc/add_delete_update_item_bloc/add_delete_update_item_state.dart';
import '../widgets/checkbox_option.dart';
import '../widgets/dotted_border_image_choose.dart';
import '../widgets/border_with_name.dart';

class AddProductScreen extends StatefulWidget {
  const AddProductScreen({super.key});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  PlatformFile? h;
  bool _showDeleteIcon = false;
  Uint8List? imageBytes;
  String? imageUrl;

  final TextEditingController controllerName = TextEditingController();
  final TextEditingController controllerMinimumStockLevel = TextEditingController();
  final TextEditingController controllerMaximumStockLevel = TextEditingController();
  final TextEditingController controllerTotalAvailableQuantity = TextEditingController();
  final TextEditingController controllerBarcode = TextEditingController();
  final TextEditingController controllerDescription = TextEditingController();
  final TextEditingController controllerCode = TextEditingController();
  final TextEditingController controllerSellingPrice = TextEditingController();
  final TextEditingController controllerTemperatureMin = TextEditingController();
  final TextEditingController controllerTemperatureMax = TextEditingController();
  final TextEditingController controllerHumidityMax = TextEditingController();
  final TextEditingController controllerHumidityMin = TextEditingController();

  bool requiresShade = false;
  bool requiresVentilation = false;
  bool requiresDarkness = false;

  UnitModel? selectedUnit;
  CategoryModel? selectedCategory;
  SupplierEntity? selectedSupplier;

  @override
  void initState() {
    h = null;
    imageBytes = null;
    context.read<UnitBaseBloc>().add(FetchUnits());
    context.read<CategoryBloc>().add(FetchCategoriesEvent());
    context.read<SupplierBloc>().add(LoadSuppliersEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AddDeleteUpdateItemBloc, AddDeleteUpdateItemState>(
      listener: (context, state) {
        if (state is MessageAddDeleteUpdateItemState) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Colors.green,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          );
        } else if (state is ErrorAddDeleteUpdateItemState) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: Scaffold(
            backgroundColor: Colors.transparent,
            body: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeaderSection(),
                Row(
                  children: [
                    Column(
                      children: [
                        _buildProductInfoSection(),
                        _buildQuantitySection(),
                        _buildUnitAndPriceSection(),
                      ],
                    ),
                    Column(
                      children: [
                        _buildCategorySection(),
                        _buildStorageConditionsSection(),
                        _buildActionButtons(),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderSection() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "اضافة منتج جديد",
            style: TextStyle(
              fontSize: titleFontSize,
              fontWeight: FontWeight.bold,
            ),
          ),
          ResponsiveSizedBox(heightPercent: 0.01),
          Text(
            "اضف منتج جديد الى مستودعك",
            style: TextStyle(fontSize: generaleFontSize, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildProductInfoSection() {
    return BorderWithName(
      width: 0.4,
      name: 'اسم و توصف المنتج',
      child: ResponsivePadding(
        percentage: 0.013,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                ResponsiveSizedBox(heightPercent: 0.01),
                MouseRegion(
                  onEnter: (_) => setState(() => _showDeleteIcon = true),
                  onExit: (_) => setState(() => _showDeleteIcon = false),
                  child: imageBytes == null
                      ? DottedBorderImageChoose(onPressed: pickFile)
                      : Stack(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          border: BoxBorder.all(color: borderColor),
                          borderRadius: BorderRadius.circular(radius),
                        ),
                        width: 143,
                        height: 143,
                        child: Image.memory(
                          imageBytes!,
                          fit: BoxFit.fill,
                        ),
                      ),
                      if (_showDeleteIcon)
                        Positioned(
                          bottom: 0,
                          left: 0,
                          child: IconButton(
                            iconSize: 20,
                            onPressed: () =>
                                setState(() => imageBytes = null),
                            color: Colors.redAccent,
                            icon: Icon(Icons.delete_outline),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
            ResponsiveSizedBox(widthPercent: 0.01),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildTextFieldWithLabel(
                      label: "اسم المنتج",
                      controller: controllerName,
                    ),
                    _buildTextFieldWithLabel(
                      label: "وصف المنتج",
                      controller: controllerDescription,
                    ),
                  ],
                ),
                Row(
                  children: [
                    _buildTextFieldWithLabel(
                      label: "الباركود الخاص بالمنتج",
                      controller: controllerBarcode,
                      widthPercent: 0.13,
                      isSubTitle: true,
                    ),
                    ResponsiveSizedBox(widthPercent: 0.01),
                    _buildTextFieldWithLabel(
                      label: "الكود الخاص بالمنتج",
                      controller: controllerCode,
                      widthPercent: 0.13,
                      isSubTitle: true,
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuantitySection() {
    return BorderWithName(
      width: 0.4,
      name: 'الكمية',
      child: ResponsivePadding(
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildTextFieldWithLabel(
                  label: "الكمية المتاحة",
                  controller: controllerTotalAvailableQuantity,
                  widthPercent: 0.112,
                  isNumeric: true,
                  isSubTitle: true,
                ),
                ResponsiveSizedBox(widthPercent: 0.02),
                _buildTextFieldWithLabel(
                  label: "الحد الأدنى للمخزون",
                  controller: controllerMinimumStockLevel,
                  widthPercent: 0.112,
                  isNumeric: true,
                  isSubTitle: true,
                ),
                ResponsiveSizedBox(widthPercent: 0.02),
                _buildTextFieldWithLabel(
                  label: "الحد الأقصى للمخزون",
                  controller: controllerMaximumStockLevel,
                  widthPercent: 0.112,
                  isNumeric: true,
                  isSubTitle: true,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUnitAndPriceSection() {
    return BorderWithName(
      width: 0.4,
      name: 'الواحدة الاساسية والسعر',
      child: ResponsivePadding(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "سعر المبيع ",
                      style: TextStyle(
                        color: borderColor,
                        fontSize: subTitleFontSize,
                      ),
                    ),
                    ResponsiveSizedBox(widthPercent: 0.005),
                    ResponsiveSizedBox(
                      heightPercent: 0.05,
                      widthPercent: 0.1,
                      child: CustomTextField(
                        isNumeric: true,
                        controller: controllerSellingPrice,
                        color: borderColor,
                      ),
                    ),
                    ResponsiveSizedBox(widthPercent: 0.01),
                  ],
                ),
                ResponsiveSizedBox(
                  heightPercent: 0.05,
                  widthPercent: 0.215,
                  child: BlocBuilder<UnitBaseBloc, UnitState>(
                    builder: (context, state) {
                      if (state is UnitLoading) {
                        return Expanded(
                          child: Container(
                            child: Center(
                              child: const CircularProgressIndicator(),
                            ),
                          ),
                        );
                      } else if (state is UnitLoaded) {
                        final items = state.units;
                        return Container(
                          constraints: BoxConstraints(maxHeight: 1),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(color: borderColor, width: 1),
                            color: backColorApp,
                          ),
                          padding: EdgeInsets.symmetric(horizontal: 16),
                          child: DropdownButton<UnitModel>(
                            dropdownColor: backColorApp,
                            value: selectedUnit,
                            underline: SizedBox(),
                            isExpanded: true,
                            hint: Text(
                              'اختر واحدة المنتج',
                              style: TextStyle(color: borderColor),
                            ),
                            icon: Icon(
                              Icons.arrow_drop_down,
                              color: borderColor,
                            ),
                            iconSize: 28,
                            style: TextStyle(color: Colors.black, fontSize: 16),
                            borderRadius: BorderRadius.circular(12),
                            onChanged: (UnitModel? newValue) {
                              if (newValue?.id == -1) {
                                _showAddUnitDialog(context);
                              } else {
                                setState(() => selectedUnit = newValue);
                              }
                            },
                            items: [
                              ...items.map((UnitModel units) {
                                return DropdownMenuItem<UnitModel>(
                                  value: units,
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(vertical: 0),
                                    child: Text(
                                      units.name!,
                                      style: TextStyle(fontSize: 16),
                                    ),
                                  ),
                                );
                              }).toList(),
                              DropdownMenuItem<UnitModel>(
                                value: UnitModel(
                                  id: -1,
                                  name: 'إضافة وحدة جديدة',
                                  type: 'add',
                                ),
                                child: Padding(
                                  padding: EdgeInsets.symmetric(vertical: 0),
                                  child: Row(
                                    children: [
                                      Icon(Icons.add, color: colorApp),
                                      SizedBox(width: 8),
                                      Text(
                                        'إضافة وحدة جديدة',
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: colorApp,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      } else if (state is UnitError) {
                        return Text("خطأ: ${state.message}");
                      }
                      return const SizedBox();
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategorySection() {
    return BorderWithName(
      width: 0.4,
      name: ' المجموعة',
      child: ResponsivePadding(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ResponsiveSizedBox(
              heightPercent: 0.06,
              widthPercent: 0.4,
              child: BlocBuilder<CategoryBloc, CategoryState>(
                builder: (context, state) {
                  if (state is CategoryLoading) {
                    return Expanded(
                      child: Container(
                        child: Center(child: const CircularProgressIndicator()),
                      ),
                    );
                  } else if (state is CategoryLoaded) {
                    final items = state.categories;
                    return Column(
                      children: [
                        Container(
                          constraints: BoxConstraints(maxHeight: 40),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(color: borderColor, width: 1),
                            color: backColorApp,
                          ),
                          padding: EdgeInsets.symmetric(horizontal: 16),
                          child: DropdownButton<CategoryModel>(
                            dropdownColor: backColorApp,
                            value: selectedCategory,
                            underline: SizedBox(),
                            isExpanded: true,
                            hint: Text(
                              'اختر المجموعة التي ينتمي اليها',
                              style: TextStyle(color: borderColor),
                            ),
                            icon: Icon(
                              Icons.arrow_drop_down,
                              color: borderColor,
                            ),
                            iconSize: 28,
                            style: TextStyle(color: Colors.black, fontSize: 16),
                            borderRadius: BorderRadius.circular(12),
                            onChanged: (CategoryModel? newValue) {
                              setState(() => selectedCategory = newValue);
                            },
                            items: items.map((CategoryModel category) {
                              return DropdownMenuItem<CategoryModel>(
                                value: category,
                                child: Text(
                                  category.name,
                                  style: TextStyle(fontSize: 16),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ],
                    );
                  } else if (state is CategoryError) {
                    return Text("خطأ: ${state.message}");
                  }
                  return const SizedBox();
                },
              ),
            ),
            ResponsiveSizedBox(heightPercent: 0.03),
            ResponsiveSizedBox(
              heightPercent: 0.06,
              widthPercent: 0.40,
              child: BlocBuilder<SupplierBloc, SupplierState>(
                builder: (context, state) {
                  if (state is Loading) {
                    return Expanded(
                      child: Container(
                        child: Center(child: const CircularProgressIndicator()),
                      ),
                    );
                  } else if (state is Loaded) {
                    final items = state.supplier;
                    return Column(
                      children: [
                        Container(
                          constraints: BoxConstraints(maxHeight: 40),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(color: borderColor, width: 1),
                            color: backColorApp,
                          ),
                          padding: EdgeInsets.symmetric(horizontal: 16),
                          child: DropdownButton<SupplierEntity>(
                            dropdownColor: backColorApp,
                            value: selectedSupplier,
                            underline: SizedBox(),
                            isExpanded: true,
                            hint: Text(
                              'اختر الشركة التي ينتمي اليها',
                              style: TextStyle(color: borderColor),
                            ),
                            icon: Icon(
                              Icons.arrow_drop_down,
                              color: borderColor,
                            ),
                            iconSize: 28,
                            style: TextStyle(color: Colors.black, fontSize: 16),
                            borderRadius: BorderRadius.circular(12),
                            onChanged: (SupplierEntity? newValue) {
                              setState(() => selectedSupplier = newValue);
                            },
                            items: items.map((SupplierEntity category) {
                              return DropdownMenuItem<SupplierEntity>(
                                value: category,
                                child: Padding(
                                  padding: EdgeInsets.symmetric(vertical: 0),
                                  child: Text(
                                    category.name!,
                                    style: TextStyle(fontSize: 16),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ],
                    );
                  } else if (state is Error) {
                    return Text("خطأ: ${state.message}");
                  }
                  return const SizedBox();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStorageConditionsSection() {
    return BorderWithName(
      width: 0.4,
      name: 'شروط التخزين',
      child: ResponsivePadding(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: borderColor),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ResponsivePadding(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "درجة الحرارة (°C)",
                            style: TextStyle(
                              color: borderColor,
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          ResponsiveSizedBox(heightPercent: 0.01),
                          Row(
                            children: [
                              Expanded(
                                child: ResponsiveSizedBox(
                                  heightPercent: 0.05,
                                  child: CustomTextField(
                                    color: borderColor,
                                    controller: controllerTemperatureMin,
                                    isNumeric: true,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 4),
                                child: Text(
                                  "-",
                                  style: TextStyle(color: Colors.grey),
                                ),
                              ),
                              Expanded(
                                child: ResponsiveSizedBox(
                                  heightPercent: 0.05,
                                  child: CustomTextField(
                                    color: borderColor,
                                    controller: controllerTemperatureMax,
                                    isNumeric: true,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                VerticalDivider(
                  color: borderColor,
                  thickness: 1,
                  indent: 10,
                  endIndent: 10,
                ),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: borderColor),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ResponsivePadding(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "الرطوبة (%)",
                            style: TextStyle(
                              color: borderColor,
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          ResponsiveSizedBox(heightPercent: 0.01),
                          Row(
                            children: [
                              Expanded(
                                child: ResponsiveSizedBox(
                                  heightPercent: 0.05,
                                  child: CustomTextField(
                                    color: borderColor,
                                    controller: controllerHumidityMin,
                                    isNumeric: true,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 4),
                                child: Text(
                                  "-",
                                  style: TextStyle(color: Colors.grey),
                                ),
                              ),
                              Expanded(
                                child: ResponsiveSizedBox(
                                  heightPercent: 0.05,
                                  child: CustomTextField(
                                    color: borderColor,
                                    controller: controllerHumidityMax,
                                    isNumeric: true,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: borderColor),
                borderRadius: BorderRadius.circular(8),
              ),
              padding: EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "متطلبات البيئة",
                    style: TextStyle(
                      color: borderColor,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  ResponsiveSizedBox(heightPercent: 0.02),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      buildCheckboxOption(
                        label: "يتطلب ظلاً",
                        value: requiresShade,
                        onChanged: (bool? newValue) {
                          if (newValue != null) {
                            setState(() => requiresShade = newValue);
                          }
                        },
                      ),
                      buildCheckboxOption(
                        label: "يتطلب ظلاماً",
                        value: requiresDarkness,
                        onChanged: (bool? newValue) {
                          if (newValue != null) {
                            setState(() => requiresDarkness = newValue);
                          }
                        },
                      ),
                      buildCheckboxOption(
                        label: "يتطلب تهوية",
                        value: requiresVentilation,
                        onChanged: (bool? newValue) {
                          if (newValue != null) {
                            setState(() => requiresVentilation = newValue);
                          }
                        },
                      ),
                    ],
                  ),
                  ResponsiveSizedBox(heightPercent: 0.02),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons() {
    return BlocConsumer<AddDeleteUpdateItemBloc, AddDeleteUpdateItemState>(
      listener: (context, state) {
        if (state is MessageAddDeleteUpdateItemState) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Colors.green,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          );
          _resetForm();
        } else if (state is ErrorAddDeleteUpdateItemState) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      builder: (context, state) {
        return Column(
          children: [
            ResponsiveSizedBox(heightPercent: 0.02),
            Row(
              children: [
                // زر الإلغاء
                ResponsiveSizedBox(
                  heightPercent: 0.07,
                  widthPercent: 0.09,
                  child: TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.grey[200],
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: EdgeInsets.symmetric(vertical: 12),
                    ),
                    onPressed: _resetForm,
                    child: Text(
                      "الغاء",
                      style: TextStyle(color: Colors.grey[700]),
                    ),
                  ),
                ),
                ResponsiveSizedBox(widthPercent: 0.02),
                // زر التأكيد
                ResponsiveSizedBox(
                  heightPercent: 0.07,
                  widthPercent: 0.09,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colorApp,
                      padding: EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      elevation: 2,
                    ),
                    onPressed: state is LoadingAddDeleteUpdateItemState
                        ? null
                        : _submitForm,
                    child: state is LoadingAddDeleteUpdateItemState
                        ? SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                        : Text(
                      "تأكيد اضافة المنتج",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  Widget _buildTextFieldWithLabel({
    required String label,
    required TextEditingController controller,
    double widthPercent = 0.27,
    bool isNumeric = false,
    bool isSubTitle = false,
  }) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: borderColor,
            fontSize: isSubTitle ? subTitleFontSize : null,
          ),
        ),
        ResponsiveSizedBox(heightPercent: 0.01),
        ResponsiveSizedBox(
          heightPercent: 0.05,
          widthPercent: widthPercent,
          child: CustomTextField(
            controller: controller,
            color: borderColor,
            isNumeric: isNumeric,
          ),
        ),
      ],
    );
  }



  void _resetForm() {
    setState(() {
      controllerName.clear();
      controllerMinimumStockLevel.clear();
      controllerMaximumStockLevel.clear();
      controllerTotalAvailableQuantity.clear();
      controllerBarcode.clear();
      controllerDescription.clear();
      controllerCode.clear();
      controllerSellingPrice.clear();
      controllerTemperatureMin.clear();
      controllerTemperatureMax.clear();
      controllerHumidityMax.clear();
      controllerHumidityMin.clear();

      requiresShade = false;
      requiresVentilation = false;
      requiresDarkness = false;

      selectedUnit = null;
      selectedCategory = null;
      selectedSupplier = null;

      imageBytes = null;
    });
  }

  void _submitForm() {
    // التحقق من الحقول المطلوبة
    if (controllerName.text.isEmpty ||
        selectedUnit == null ||
        selectedCategory == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('الرجاء إدخال جميع الحقول المطلوبة'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    ItemEntities item = ItemEntities(
      image: h,
      sellingPrice: controllerSellingPrice.text,
      barcode: controllerBarcode.text,
      baseUnitId: selectedUnit?.id.toString(),
      categoryId: selectedCategory?.id.toString(),
      code: controllerCode.text,
      maximumStockLevel: controllerMaximumStockLevel.text,
      minimumStockLevel: controllerMinimumStockLevel.text,
      totalAvailableQuantity: controllerTotalAvailableQuantity.text,
      name: controllerName.text,
      description: controllerDescription.text,
      supplierId: selectedSupplier?.id.toString(),
      storageConditions: StorageConditions(
        temperature: Temperature(
          max: controllerTemperatureMax.text,
          min: controllerTemperatureMin.text,
        ),
        environment: Environment(
          requiresDarkness: requiresDarkness ? 1.toString() : 0.toString(),
          requiresShade: requiresShade ? 1.toString() : 0.toString(),
          requiresVentilation: requiresVentilation ? 1.toString() : 0.toString(),
        ),
      ),
    );

    context.read<AddDeleteUpdateItemBloc>().add(AddItemEvent(item: item));
  }
  void _showAddUnitDialog(BuildContext context) {
    final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
    final TextEditingController nameController = TextEditingController();
    String? selectedUnitType;

    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.0),
            ),
            elevation: 10,
            backgroundColor: Colors.transparent,
            child: Container(
              constraints: BoxConstraints(maxWidth: 500),
              padding: EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
              ),
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // العنوان
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'إضافة وحدة جديدة',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: colorApp,
                            ),
                          ),
                          IconButton(
                            icon: Icon(Icons.close, color: Colors.grey),
                            onPressed: () => Navigator.of(dialogContext).pop(),
                          ),
                        ],
                      ),
                      Divider(color: Colors.grey[300]),
                      SizedBox(height: 16),

                      // حقل اسم الوحدة
                      Text(
                        'اسم الوحدة',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.grey[700],
                        ),
                      ),
                      SizedBox(height: 8),
                      TextFormField(
                        cursorColor: colorApp,
                        controller: nameController,
                        decoration: InputDecoration(
                          hintText: 'أدخل اسم الوحدة',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide(color: colorApp, width: 2),
                          ),
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'يرجى إدخال اسم الوحدة';
                          }
                          if (value.length < 2) {
                            return 'يجب أن يكون اسم الوحدة على الأقل حرفين';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 20),

                      // حقل نوع الوحدة
                      Text(
                        'نوع الوحدة',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.grey[700],
                        ),
                      ),
                      SizedBox(height: 8),
                      DropdownButtonFormField<String>(
                        dropdownColor: Colors.white,
                        value: selectedUnitType,
                        isExpanded: true,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide(color: colorApp, width: 2),
                          ),
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                        ),
                        items: [
                          DropdownMenuItem(
                            value: 'count',
                            child: Text('عدد'),
                          ),
                          DropdownMenuItem(
                            value: 'volume',
                            child: Text('حجم'),
                          ),
                          DropdownMenuItem(
                            value: 'weight',
                            child: Text('وزن '),
                          ),
                        ],
                        onChanged: (String? newValue) {
                          selectedUnitType = newValue;
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'يرجى اختيار نوع الوحدة';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 24),

                      // أزرار الإجراءات
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () => Navigator.of(dialogContext).pop(),
                              style: OutlinedButton.styleFrom(
                                padding: EdgeInsets.symmetric(vertical: 16),
                                side: BorderSide(color: colorApp),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              child: Text(
                                'إلغاء',
                                style: TextStyle(
                                  color: colorApp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                if (_formKey.currentState!.validate()) {
                                  final name = nameController.text.trim();
                                  if (name.isNotEmpty && selectedUnitType != null) {
                                    context.read<UnitBaseBloc>().add(
                                      AddUnit(
                                          name: name,
                                          type: selectedUnitType!
                                      ),
                                    );
                                    Navigator.of(dialogContext).pop();

                                    // إظهار رسالة نجاح
                                    // ScaffoldMessenger.of(context).showSnackBar(
                                    //   SnackBar(
                                    //     content: Text('تم إضافة الوحدة بنجاح'),
                                    //     backgroundColor: Colors.green,
                                    //   ),
                                    // );
                                  }
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: colorApp,
                                padding: EdgeInsets.symmetric(vertical: 16),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              child: Text(
                                'إضافة',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.image,
      allowMultiple: false,
      withData: true,
    );
    if (result != null && result.files.isNotEmpty) {
      setState(() {
        h = result.files.single;
        imageBytes = h?.bytes;
      });
    } else {
      if (kDebugMode) {
        print("No file selected");
      }
    }
  }

  @override
  void dispose() {
    imageBytes = null;
    super.dispose();
  }
}