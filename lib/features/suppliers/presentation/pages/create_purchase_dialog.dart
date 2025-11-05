import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart' show DateFormat;

import '../../../../core/strings/colors.dart';
import '../../../../core/widgets/responsive_sized_box.dart';
import '../../../../injection_container.dart';
import '../../../item/data/models/unit_model.dart';
import '../../../item/presentation/bloc/base_unit/unit_bloc.dart';
import '../../../item/presentation/bloc/base_unit/unit_event.dart';
import '../../../item/presentation/bloc/base_unit/unit_state.dart';
import '../../../unit/model/unit_item_model.dart';
import '../../../unit/show_item_units_bloc/show_item_units_bloc.dart';
import '../../../unit/show_item_units_bloc/show_item_units_event.dart';
import '../../../unit/show_item_units_bloc/show_item_units_state.dart';
import '../../data/models/order_data_model.dart';
import '../../domain/entities/item_supplier_entity.dart';
import '../bloc/purchase_order/purchase_order_bloc.dart';
import '../bloc/purchase_order/purchase_order_event.dart';
import '../bloc/purchase_order/purchase_order_state.dart';

class CreatePurchaseDialog extends StatefulWidget {
  final int supplierId;
  final String supplierName;
  final List<int> selectedItems;
  final List<ItemSupplierEntity> items;

  const CreatePurchaseDialog({
    super.key,
    required this.supplierId,
    required this.supplierName,
    required this.selectedItems,
    required this.items,
  });

  @override
  State<CreatePurchaseDialog> createState() => _CreateOrderDialogContentState();
}

class _CreateOrderDialogContentState extends State<CreatePurchaseDialog> {
  final _formKey = GlobalKey<FormState>();
  late DateTime _expectedDeliveryDate;
  final _notesController = TextEditingController();
  final Map<int, TextEditingController> _quantityControllers = {};
  final Map<int, TextEditingController> _priceControllers = {};
  final Map<int, TextEditingController> _weightUnitControllers = {};
  final Map<int, ItemUnit?> _unitControllers = {};
  final Map<int, String?> _unitErrorMessages = {};
  final Map<int, UnitsBloc> _unitBlocs = {}; // Bloc منفصل لكل عنصر

  @override
  void initState() {
    super.initState();

    _expectedDeliveryDate = DateTime.now().add(const Duration(days: 7));

    for (var itemId in widget.selectedItems) {
      _quantityControllers[itemId] = TextEditingController(text: '1');
      _priceControllers[itemId] = TextEditingController();
      _weightUnitControllers[itemId] = TextEditingController();
      _unitErrorMessages[itemId] = null;

      _unitBlocs[itemId] = sl<UnitsBloc>()..add(LoadUnitsEvent(itemId));
    }
  }

  @override
  void dispose() {
    _notesController.dispose();
    for (var controller in _quantityControllers.values) {
      controller.dispose();
    }
    for (var controller in _priceControllers.values) {
      controller.dispose();
    }
    for (var controller in _weightUnitControllers.values) {
      controller.dispose();
    }

    // التخلص من جميع الـ Blocs
    for (var bloc in _unitBlocs.values) {
      bloc.close();
    }

    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _expectedDeliveryDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _expectedDeliveryDate) {
      setState(() => _expectedDeliveryDate = picked);
    }
  }

  bool _validateUnits() {
    bool isValid = true;
    setState(() {
      for (var itemId in widget.selectedItems) {
        if (_unitControllers[itemId] == null) {
          _unitErrorMessages[itemId] = 'يجب اختيار الوحدة';
          isValid = false;
        } else {
          _unitErrorMessages[itemId] = null;
        }
      }
    });
    return isValid;
  }

  // دالة لإنشاء OrderData من البيانات المدخلة
  OrderData _createOrderData() {
    final List<OrderItem> orderItems = widget.selectedItems.map((itemId) {
      return OrderItem(
        unitWeight: double.parse(_weightUnitControllers[itemId]!.text),
        itemId: itemId,
        unitId: _unitControllers[itemId]!.unitId!,
        quantity: int.parse(_quantityControllers[itemId]!.text),
        price: double.parse(_priceControllers[itemId]!.text),
      );
    }).toList();

    return OrderData(
      supplierId: widget.supplierId,
      expectedDeliveryDate: DateFormat('yyyy-MM-dd').format(_expectedDeliveryDate),
      orderNotes: _notesController.text,
      items: orderItems,
    );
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
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'إنشاء طلبية لـ ${widget.supplierName}',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: colorApp,
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.close, color: Colors.grey),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
            Divider(height: 30, thickness: 1),
            BlocListener<CreatePurchaseOrderBloc, PurchaseOrderState>(
              listener: (context, state) {
                if (state is CreatePurchaseOrderSuccess) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('تم إنشاء الطلبية بنجاح'),
                      backgroundColor: Colors.green,
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  );
                  Navigator.of(context).pop();
                } else if (state is CreatePurchaseOrderFailure) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(state.error),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
              child: Form(
                key: _formKey,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildOrderInfoSection(),
                      SizedBox(height: 24),
                      _buildItemsSection(),
                      SizedBox(height: 30),
                      _buildActionButtons(),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderInfoSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'معلومات الطلبية',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.grey[700],
          ),
        ),
        SizedBox(height: 16),
        Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.grey[50],
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.grey[300]!),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Icon(Icons.calendar_today, color: colorApp, size: 20),
                  SizedBox(width: 10),
                  Text(
                    'تاريخ التوصيل المتوقع:',
                    style: TextStyle(fontSize: 16),
                  ),
                  Spacer(),
                  TextButton(
                    onPressed: () => _selectDate(context),
                    style: TextButton.styleFrom(
                      foregroundColor: colorApp,
                      padding: EdgeInsets.zero,
                    ),
                    child: Row(
                      children: [
                        Text(
                          '${_expectedDeliveryDate.year}/${_expectedDeliveryDate.month}/${_expectedDeliveryDate.day}',
                          style: TextStyle(fontSize: 16),
                        ),
                        SizedBox(width: 8),
                        Icon(Icons.edit_calendar, color: colorApp),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16),
              TextFormField(
                controller: _notesController,
                decoration: InputDecoration(
                  labelText: 'ملاحظات الطلبية',
                  labelStyle: TextStyle(color: Colors.grey[700]),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: Colors.grey[300]!),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: Colors.grey[300]!),
                  ),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: Colors.grey[300]!),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
                maxLines: 3,
                style: TextStyle(fontSize: 16),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildItemsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'المواد المطلوبة',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.grey[700],
          ),
        ),
        SizedBox(height: 16),
        ...widget.selectedItems.map((itemId) {
          final item = widget.items.firstWhere((e) => e.id == itemId);
          return Container(
            margin: EdgeInsets.only(bottom: 16),
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.grey[300]!),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.inventory_2_outlined, color: colorApp),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        item.name!,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),
                Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: _buildInputField(
                            controller: _quantityControllers[itemId]!,
                            label: 'الكمية',
                            icon: Icons.numbers,
                          ),
                        ),
                        SizedBox(width: 16),
                        Expanded(
                          child: _buildInputField(
                            controller: _priceControllers[itemId]!,
                            label: 'السعر',
                            icon: Icons.attach_money,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(child: _buildUnitDropdown(itemId)),
                        SizedBox(width: 16),
                        Expanded(
                          child: _buildInputField(
                            controller: _weightUnitControllers[itemId]!,
                            label: 'وزن الوحدة',
                            icon: Icons.balance,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          );
        }).toList(),
      ],
    );
  }

  Widget _buildUnitDropdown(int itemId) {
    return BlocProvider.value(
      value: _unitBlocs[itemId]!,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "الوحدة",
            style: TextStyle(color: Colors.grey[700], fontSize: 14),
          ),
          SizedBox(height: 6),
          BlocBuilder<UnitsBloc, UnitsState>(
            builder: (context, state) {
              if (state is UnitsLoading) {
                return Center(child: CircularProgressIndicator());
              } else if (state is UnitsLoaded) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: _unitErrorMessages[itemId] != null
                              ? Colors.red
                              : Colors.grey[300]!,
                          width: 1,
                        ),
                        color: Colors.white,
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      child: DropdownButton<ItemUnit>(
                        dropdownColor: backColorApp,
                        value: _unitControllers[itemId],
                        underline: SizedBox(),
                        isExpanded: true,
                        hint: Text(
                          'اختر واحدة المنتج',
                          style: TextStyle(color: borderColor),
                        ),
                        icon: Icon(Icons.arrow_drop_down, color: borderColor),
                        iconSize: 28,
                        style: TextStyle(color: Colors.black, fontSize: 16),
                        borderRadius: BorderRadius.circular(12),
                        onChanged: (ItemUnit? newValue) {
                          setState(() {
                            print(newValue);
                            _unitControllers[itemId] = newValue;
                            _unitErrorMessages[itemId] = null;
                          });
                        },
                        items: [
                          ...state.itemUnits.map((ItemUnit unit) {
                            return DropdownMenuItem<ItemUnit>(
                              value: unit,
                              child: Padding(
                                padding: EdgeInsets.symmetric(vertical: 0),
                                child: Text(unit.unit!.name!),
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                    if (_unitErrorMessages[itemId] != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 4.0, left: 12.0),
                        child: Text(
                          _unitErrorMessages[itemId]!,
                          style: TextStyle(color: Colors.red, fontSize: 12),
                        ),
                      ),
                  ],
                );
              } else if (state is UnitsError) {
                return Text("خطأ: ${state.message}");
              }
              return SizedBox();
            },
          ),
        ],
      ),
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(color: Colors.grey[700], fontSize: 14)),
        SizedBox(height: 8),
        TextFormField(
          controller: controller,
          decoration: InputDecoration(
            prefixIcon: Icon(icon, color: Colors.grey[600]),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            filled: true,
            fillColor: Colors.white,
          ),
          keyboardType: TextInputType.number,
          validator: (value) {
            if (value == null || value.isEmpty) return 'هذا الحقل مطلوب';
            if (double.tryParse(value) == null) return 'يجب أن يكون رقماً';
            return null;
          },
          style: TextStyle(fontSize: 16),
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    return BlocBuilder<CreatePurchaseOrderBloc, PurchaseOrderState>(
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
              onPressed: () => Navigator.of(context).pop(),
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
              onPressed: state is CreatePurchaseOrderLoading
                  ? null
                  : () {
                if (_formKey.currentState!.validate() &&
                    _validateUnits()) {
                  final orderData = _createOrderData();
                  print(orderData.toJson());

                  context.read<CreatePurchaseOrderBloc>().add(
                    SubmitPurchaseOrderEvent(orderData),
                  );
                }
              },
              child: state is CreatePurchaseOrderLoading
                  ? SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2,
                ),
              )
                  : Text('تأكيد الطلبية', style: TextStyle(fontSize: 16)),
            ),
          ],
        );
      },
    );
  }
}