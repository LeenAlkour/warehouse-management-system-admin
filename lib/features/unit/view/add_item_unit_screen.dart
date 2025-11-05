import 'package:admin/features/item/data/models/item_model.dart';
import 'package:admin/features/item/domain/entities/item_entity.dart';
import 'package:admin/features/unit/model/unit_item_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/strings/colors.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../../core/widgets/responsive_sized_box.dart';
import '../../item/data/models/unit_model.dart';
import '../../item/presentation/bloc/base_unit/unit_bloc.dart';
import '../../item/presentation/bloc/base_unit/unit_event.dart';
import '../../item/presentation/bloc/base_unit/unit_state.dart';
import '../../item/presentation/bloc/item_bloc/show_item_bloc/items_bloc.dart';
import '../../item/presentation/bloc/item_bloc/show_item_bloc/items_event.dart';
import '../../item/presentation/bloc/item_bloc/show_item_bloc/items_state.dart';
import '../../item/presentation/widgets/checkbox_option.dart';
import '../add_item_unit_bloc/add_item_unit_bloc.dart';
import '../add_item_unit_bloc/add_item_unit_event.dart';
import '../add_item_unit_bloc/add_item_unit_state.dart';


void showAddItemUnitDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return Directionality(
        textDirection: TextDirection.rtl,
        child: Dialog(
          insetPadding: EdgeInsets.all(20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          elevation: 10,
          child: AddItemUnitDialog(),
        ),
      );
    },
  );
}

class AddItemUnitDialog extends StatefulWidget {
  const AddItemUnitDialog({super.key});

  @override
  State<AddItemUnitDialog> createState() => _AddItemUnitDialogState();
}

class _AddItemUnitDialogState extends State<AddItemUnitDialog> {
  final TextEditingController _controllerSellingPrice = TextEditingController();
  final TextEditingController _controllerConversionFactor =
  TextEditingController();
  bool _isDefault = false;
  final _formKey = GlobalKey<FormState>();

  UnitModel? selectedUnit;
  ItemEntities? selectedItem;

  // متغيرات جديدة للتحقق من الصحة
  String? _unitError;
  String? _itemError;
  bool _unitTouched = false;
  bool _itemTouched = false;

  @override
  void initState() {
    context.read<UnitBaseBloc>().add(FetchUnits());
    context.read<ItemBloc>().add(GetAllItemEvent());

    // إضافة مستمعين للتغيرات
    _controllerSellingPrice.addListener(_validateNumericFields);
    _controllerConversionFactor.addListener(_validateNumericFields);

    super.initState();
  }

  @override
  void dispose() {
    _controllerSellingPrice.removeListener(_validateNumericFields);
    _controllerConversionFactor.removeListener(_validateNumericFields);
    super.dispose();
  }

  void _validateNumericFields() {
    // التحقق من الحقول الرقمية أثناء الكتابة
    if (_controllerSellingPrice.text.isNotEmpty &&
        double.tryParse(_controllerSellingPrice.text) == null) {
      _formKey.currentState!.validate();
    }

    if (_controllerConversionFactor.text.isNotEmpty &&
        double.tryParse(_controllerConversionFactor.text) == null) {
      _formKey.currentState!.validate();
    }
  }

  bool _validateForm() {
    bool isValid = true;

    setState(() {
      // التحقق من الوحدة
      if (selectedUnit == null) {
        _unitError = 'يجب اختيار الوحدة';
        isValid = false;
      } else {
        _unitError = null;
      }

      // التحقق من المنتج
      if (selectedItem == null) {
        _itemError = 'يجب اختيار منتج';
        isValid = false;
      } else {
        _itemError = null;
      }
    });

    // التحقق من الحقول النصية
    if (!_formKey.currentState!.validate()) {
      isValid = false;
    }

    return isValid;
  }

  void _markAllAsTouched() {
    setState(() {
      _unitTouched = true;
      _itemTouched = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(maxWidth: 800),
      padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: BlocListener<AddUnitBloc, AddItemUnitState>(
          listener: (context, state) {
            if (state is AddUnitSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('تم اضافة وحدة بنجاح'),
                  backgroundColor: Colors.green,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              );
              Navigator.of(context).pop(); // إغلاق الـ Dialog بعد النجاح
            } else if (state is AddUnitError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.errorMessage),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'إضافة وحدة منتج',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: colorApp,
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.close, color: Colors.grey),
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                    ),
                  ],
                ),
                Divider(height: 30, thickness: 1),

                // Dropdown المنتج
                _buildDropdownSection(
                  title: 'المنتج',
                  required: true,
                  child: BlocBuilder<ItemBloc, ItemState>(
                    builder: (context, state) {
                      if (state is LoadingItemsState) {
                        return Center(child: CircularProgressIndicator());
                      } else if (state is LoadedItemsState) {
                        return _buildItemDropdown(state.item);
                      } else if (state is ErrorItemsState) {
                        return Text(
                          "خطأ: ${state.message}",
                          style: TextStyle(color: Colors.red),
                        );
                      }
                      return SizedBox();
                    },
                  ),
                ),

                SizedBox(height: 15),

                // Dropdown الوحدة
                _buildDropdownSection(
                  title: 'الوحدة',
                  required: true,
                  child: BlocBuilder<UnitBaseBloc, UnitState>(
                    builder: (context, state) {
                      if (state is UnitLoading) {
                        return Center(child: CircularProgressIndicator());
                      } else if (state is UnitLoaded) {
                        return _buildUnitDropdown(state.units);
                      } else if (state is UnitError) {
                        return Text(
                          "خطأ: ${state.message}",
                          style: TextStyle(color: Colors.red),
                        );
                      }
                      return SizedBox();
                    },
                  ),
                ),

                SizedBox(height: 20),

                // سعر المبيع
                _buildInputField(
                  label: "سعر المبيع",
                  controller: _controllerSellingPrice,
                  isNumeric: true,
                  required: true,
                ),

                SizedBox(height: 15),

                // عامل التحويل
                _buildInputField(
                  label: "عامل التحويل",
                  controller: _controllerConversionFactor,
                  isNumeric: true,
                  required: true,
                ),

                SizedBox(height: 15),

                // وحدة افتراضية
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: buildCheckboxOption(
                    label: "وحدة افتراضية",
                    value: _isDefault,
                    onChanged: (bool? newValue) {
                      if (newValue != null) {
                        setState(() => _isDefault = newValue);
                      }
                    },
                  ),
                ),

                SizedBox(height: 30),

                // أزرار الإجراء
                _buildActionButtons(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDropdownSection({
    required String title,
    required Widget child,
    bool required = true,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            color: colorApp,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 8),
        child,
      ],
    );
  }

  Widget _buildUnitDropdown(List<UnitModel> units) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: _unitError != null ? Colors.red : Colors.grey.shade300,
            ),
          ),
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: DropdownButton<UnitModel>(
            value: selectedUnit,
            isExpanded: true,
            underline: SizedBox(),
            hint: Text('اختر وحدة المنتج'),
            items: [
              ...units.map((UnitModel unit) {
                return DropdownMenuItem<UnitModel>(
                  value: unit,
                  child: Text(unit.name ?? ''),
                );
              }).toList(),
              DropdownMenuItem<UnitModel>(
                value: UnitModel(id: -1, name: 'إضافة وحدة جديدة', type: 'add'),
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

            onChanged: (UnitModel? newValue) {
              setState(() {
                if (newValue?.id == -1) {
                  _showAddUnitDialog(context);
                } else {
                  setState((){ selectedUnit = newValue;
                  _unitTouched = true;
                  if (newValue != null) {
                    _unitError = null;
                  }});
                }

              });
            },
          ),
        ),
        if (_unitError != null && _unitTouched)
          Padding(
            padding: const EdgeInsets.only(top: 4, right: 8),
            child: Text(
              _unitError!,
              style: TextStyle(color: Colors.red, fontSize: 12),
            ),
          ),
      ],
    );
  }

  Widget _buildItemDropdown(List<ItemEntities> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: _itemError != null ? Colors.red : Colors.grey.shade300,
            ),
          ),
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: DropdownButton<ItemEntities>(
            value: selectedItem,
            isExpanded: true,
            underline: SizedBox(),
            hint: Text('اختر المنتج'),
            items: items.map((ItemEntities item) {
              return DropdownMenuItem<ItemEntities>(
                value: item,
                child: Text(item.name ?? ''),
              );
            }).toList(),
            onChanged: (ItemEntities? newValue) {
              setState(() {
                selectedItem = newValue;
                _itemTouched = true;
                if (newValue != null) {
                  _itemError = null;
                }
              });
            },
          ),
        ),
        if (_itemError != null && _itemTouched)
          Padding(
            padding: const EdgeInsets.only(top: 4, right: 8),
            child: Text(
              _itemError!,
              style: TextStyle(color: Colors.red, fontSize: 12),
            ),
          ),
      ],
    );
  }

  Widget _buildActionButtons() {
    return BlocBuilder<AddUnitBloc, AddItemUnitState>(
      builder: (context, state) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            TextButton(
              style: TextButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text(
                'إلغاء',
                style: TextStyle(fontSize: 16, color: Colors.grey[700]),
              ),
            ),
            SizedBox(width: 10),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: colorApp,
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                elevation: 2,
              ),
              onPressed: state is AddUnitLoading
                  ? null
                  : () {
                _markAllAsTouched();

                if (_validateForm()) {
                  context.read<AddUnitBloc>().add(
                    SubmitAddUnitEvent(
                      ItemUnit(
                        sellingPrice: double.tryParse(
                          _controllerSellingPrice.text,
                        )!,
                        unitId: selectedUnit!.id!,
                        itemId: selectedItem!.id!,
                        conversionFactor: double.tryParse(
                          _controllerConversionFactor.text,
                        )!,
                        isDefault: _isDefault,
                      ),
                    ),
                  );
                }
              },
              child: state is AddUnitLoading
                  ? SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2,
                ),
              )
                  : Text('إضافة الوحدة', style: TextStyle(fontSize: 16)),
            ),
          ],
        );
      },
    );
  }

  Widget _buildInputField({
    required String label,
    required TextEditingController controller,
    bool isNumeric = false,
    bool required = true,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: colorApp,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 8),
        TextFormField(
          controller: controller,
          decoration: InputDecoration(
            hintText: "ادخل $label",
            hintStyle: TextStyle(color: Colors.grey[600]),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color:colorApp),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.red),
            ),
            contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            filled: true,
            fillColor: Colors.white,
          ),
          keyboardType: isNumeric
              ? TextInputType.numberWithOptions(decimal: true)
              : TextInputType.text,
          validator: (value) {
            if (required && (value == null || value.isEmpty)) {
              return 'هذا الحقل مطلوب';
            }
            if (isNumeric && value != null && value.isNotEmpty) {
              if (double.tryParse(value) == null) {
                return 'يجب أن يكون رقماً';
              }
              if (double.parse(value) <= 0) {
                return 'يجب أن يكون أكبر من الصفر';
              }
            }
            return null;
          },
          style: TextStyle(fontSize: 16),
        ),
      ],
    );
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
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text('تم إضافة الوحدة بنجاح'),
                                        backgroundColor: Colors.green,
                                      ),
                                    );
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
}