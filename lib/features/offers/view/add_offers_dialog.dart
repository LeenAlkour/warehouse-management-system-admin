import 'package:admin/features/item/data/models/item_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:get_it/get_it.dart';
import '../../item/presentation/bloc/item_bloc/show_item_bloc/items_bloc.dart';
import '../../item/presentation/bloc/item_bloc/show_item_bloc/items_event.dart';
import '../../item/presentation/bloc/item_bloc/show_item_bloc/items_state.dart';
import '../../unit/show_item_units_bloc/show_item_units_bloc.dart';
import '../../unit/show_item_units_bloc/show_item_units_event.dart';
import '../../unit/show_item_units_bloc/show_item_units_state.dart';
import '../bloc/offers_event.dart';
import '../model/offer_model.dart';
import '../bloc/offers_bloc.dart';

class AddOfferDialogContent extends StatefulWidget {

  const AddOfferDialogContent({super.key, });

  @override
  State<AddOfferDialogContent> createState() => _AddOfferDialogContentState();
}

class _AddOfferDialogContentState extends State<AddOfferDialogContent> {
  final _formKey = GlobalKey<FormState>();
  final GetIt sl = GetIt.instance;
  late Offer _offer;
  final Map<int, UnitsBloc> _unitBlocs = {}; // Bloc لكل منتج

  @override
  void initState() {
    context.read<ItemBloc>().add(GetAllItemEvent());
    super.initState();
    _offer = Offer(
      discountType: 'fixed_price',
      discountValue: 10,
      isValid: true,
      description: '',
      startsAt: _formatDate(DateTime.now()),
      endsAt: _formatDate(DateTime.now().add(const Duration(days: 30))),
      offerItems: [],
    );
  }

  @override
  void dispose() {
    // تنظيف الـ Blocs عند الخروج
    _unitBlocs.values.forEach((bloc) => bloc.close());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(maxWidth: 500),
      padding: const EdgeInsets.all(24),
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
                  'إضافة عرض جديد',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1a7a74),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close, color: Colors.grey),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                ),
              ],
            ),
            const Divider(height: 30, thickness: 1),
            Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildDiscountTypeDropdown(),
                  const SizedBox(height: 20),
                  _buildDiscountValueField(),
                  const SizedBox(height: 20),
                  _buildIsValidField(),
                  const SizedBox(height: 20),
                  _buildDescriptionField(),
                  const SizedBox(height: 20),
                  _buildDateFields(),
                  const SizedBox(height: 20),
                  _buildProductsSection(),
                  const SizedBox(height: 30),
                  _buildActionButtons(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDiscountTypeDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'نوع الخصم',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.grey[700],
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey[300]!),
            borderRadius: BorderRadius.circular(8),
            color: Colors.grey[50],
          ),
          child: DropdownButtonFormField<String>(
            value: _offer.discountType,
            isExpanded: true,
            decoration: InputDecoration(
              fillColor: Colors.transparent,
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 14,
              ),
              filled: true,
            ),
            items: const [
              DropdownMenuItem(
                value: 'fixed_price',
                child: Text('سعر ثابت', style: TextStyle(fontSize: 16)),
              ),
              DropdownMenuItem(
                value: 'percentage',
                child: Text('نسبة مئوية', style: TextStyle(fontSize: 16)),
              ),
            ],
            onChanged: (value) {
              setState(() {
                _offer = _offer.copyWith(discountType: value!);
              });
            },
          ),
        ),
      ],
    );
  }

  Widget _buildDiscountValueField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'قيمة الخصم',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.grey[700],
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          decoration: InputDecoration(
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            filled: true,
            fillColor: Colors.grey[50],
            hintText: 'أدخل قيمة الخصم...',
            hintStyle: TextStyle(color: Colors.grey[500]),
            suffixIcon: Icon(
              _offer.discountType == 'percent'
                  ? Icons.percent
                  : Icons.attach_money,
              color: Colors.grey[600],
            ),
          ),
          keyboardType: TextInputType.number,
          initialValue: _offer.discountValue.toString(),
          onChanged: (value) {
            setState(() {
              _offer = _offer.copyWith(discountValue: int.parse(value));
            });
          },
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'هذا الحقل مطلوب';
            }
            if (double.tryParse(value) == null) {
              return 'يرجى إدخال رقم صحيح';
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildIsValidField() {
    return Row(
      children: [
        Checkbox(
          value: _offer.isValid,
          onChanged: (value) {
            setState(() {
              _offer = _offer.copyWith(isValid: value!);
            });
          },
          activeColor: const Color(0xFF1a7a74),
        ),
        Text(
          'العرض مفعل',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.grey[700],
          ),
        ),
      ],
    );
  }

  Widget _buildDescriptionField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'وصف العرض',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.grey[700],
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          decoration: InputDecoration(
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey[300]!),

            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            filled: true,
            fillColor: Colors.grey[50],
            hintText: 'أدخل وصف العرض هنا...',
            hintStyle: TextStyle(color: Colors.grey[500]),
          ),
          maxLines: 3,
          onChanged: (value) {
            setState(() {
              _offer = _offer.copyWith(description: value);
            });
          },
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'هذا الحقل مطلوب';
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildDateFields() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'فترة العرض',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.grey[700],
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'يبدأ في',
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 4),
                  _buildDateField(_parseDate(_offer.startsAt), Icons.calendar_today, (date) {
                    if (date != null) {
                      setState(() {
                        _offer = _offer.copyWith(startsAt: _formatDate(date));
                      });
                    }
                  }),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'ينتهي في',
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 4),
                  _buildDateField(_parseDate(_offer.endsAt), Icons.event_available, (date) {
                    if (date != null) {
                      setState(() {
                        _offer = _offer.copyWith(endsAt: _formatDate(date));
                      });
                    }
                  }),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDateField(
      DateTime date,
      IconData icon,
      ValueChanged<DateTime?> onDateSelected,
      ) {
    return InkWell(
      onTap: () async {
        final selectedDate = await showDatePicker(
          context: context,
          initialDate: date,
          firstDate: DateTime.now(),
          lastDate: DateTime(2100),
        );
        if (selectedDate != null) {
          onDateSelected(selectedDate);
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey[300]!),
          borderRadius: BorderRadius.circular(8),
          color: Colors.grey[50],
        ),
        child: Row(
          children: [
            Icon(icon, size: 18, color: Colors.grey[600]),
            const SizedBox(width: 8),
            Text(
              DateFormat('yyyy-MM-dd').format(date),
              style: const TextStyle(fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'المنتجات',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.grey[700],
          ),
        ),
        const SizedBox(height: 8),
        ..._offer.offerItems.asMap().entries.map(
              (entry) => _buildProductItem(entry.key, entry.value),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            onPressed: _addNewItem,
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFF1a7a74),
              side: const BorderSide(color: Color(0xFF1a7a74)),
              padding: const EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text('إضافة منتج'),
          ),
        ),
      ],
    );
  }

  Widget _buildProductItem(int index, OfferItem item) {
    if (item.itemId > 0 && !_unitBlocs.containsKey(item.itemId)) {
      _unitBlocs[item.itemId] = sl<UnitsBloc>();
      _unitBlocs[item.itemId]!.add(LoadUnitsEvent(item.itemId));
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(8),
        color: Colors.grey[50],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'منتج ${index + 1}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              IconButton(
                onPressed: () => _removeItem(index),
                icon: const Icon(Icons.delete, size: 18, color: Colors.red),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Product Selection from API
          Text(
            'المنتج',
            style: TextStyle(fontSize: 14, color: Colors.grey[700]),
          ),
          const SizedBox(height: 4),
          BlocBuilder<ItemBloc, ItemState>(
            builder: (context, state) {
              if (state is LoadingItemsState) {
                return const Center(child: CircularProgressIndicator());
              } else if (state is LoadedItemsState) {
                if (state.item.isEmpty) {
                  return const Text('لا توجد منتجات متاحة');
                }

                return Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey[300]!),
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.white,
                  ),
                  child: DropdownButtonFormField<int>(
                    value: item.itemId > 0 ? item.itemId : null,
                    isExpanded: true,
                    decoration: const InputDecoration(
                      fillColor: Colors.transparent,
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      filled: true,
                    ),
                    items: state.item.map((itemEntity) {
                      return DropdownMenuItem<int>(
                        value: itemEntity.id,
                        child: Text(itemEntity.name ?? ''),
                      );
                    }).toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() {
                          final newItems = List<OfferItem>.from(_offer.offerItems);
                          final selectedItem = state.item.firstWhere(
                                (e) => e.id == value,
                            orElse: () => ItemModel(id: 0, name: ''),
                          );

                          newItems[index] = newItems[index].copyWith(
                            itemId: value,
                            item: selectedItem.name,
                            itemUnitId: null,
                          );
                          _offer = _offer.copyWith(offerItems: newItems);

                          // إنشاء Bloc جديد للمنتج المختار
                          if (!_unitBlocs.containsKey(value)) {
                            _unitBlocs[value] = sl<UnitsBloc>();
                            _unitBlocs[value]!.add(LoadUnitsEvent(value));
                          }
                        });
                      }
                    },
                    validator: (value) {
                      if (value == null || value == 0) {
                        return 'يرجى اختيار منتج';
                      }
                      return null;
                    },
                  ),
                );
              } else if (state is ErrorItemsState) {
                return Text("خطأ: ${state.message}");
              }
              return const SizedBox();
            },
          ),
          const SizedBox(height: 12),

          // Unit Selection - فقط إذا كان المنتج مختاراً
          if (item.itemId > 0 && _unitBlocs.containsKey(item.itemId))
            BlocProvider.value(
              value: _unitBlocs[item.itemId]!,
              child: _buildUnitSelection(index, item),
            ),
          if (item.itemId > 0) const SizedBox(height: 12),

          // Quantity
          Text(
            'الكمية المطلوبة',
            style: TextStyle(fontSize: 14, color: Colors.grey[700]),
          ),
          const SizedBox(height: 4),
          TextFormField(
            decoration: InputDecoration(
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              filled: true,
              fillColor: Colors.white,
            ),
            keyboardType: TextInputType.number,
            initialValue: item.requiredQuantity,
            onChanged: (value) {
              setState(() {
                final newItems = List<OfferItem>.from(_offer.offerItems);
                newItems[index] = newItems[index].copyWith(requiredQuantity: value);
                _offer = _offer.copyWith(offerItems: newItems);
              });
            },
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'هذا الحقل مطلوب';
              }
              if (double.tryParse(value) == null) {
                return 'يرجى إدخال رقم صحيح';
              }
              return null;
            },
          ),
        ],
      ),
    );
  }

  Widget _buildUnitSelection(int index, OfferItem item) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'الوحدة (اختياري)',
          style: TextStyle(fontSize: 14, color: Colors.grey[700]),
        ),
        const SizedBox(height: 4),
        BlocBuilder<UnitsBloc, UnitsState>(
          builder: (context, state) {
            if (state is UnitsLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is UnitsLoaded) {
              if (state.itemUnits.isEmpty) {
                return const Text('لا توجد وحدات متاحة لهذا المنتج');
              }

              return Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey[300]!),
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.white,
                ),
                child: DropdownButtonFormField<int>(
                  value: item.itemUnitId,
                  isExpanded: true,
                  decoration: const InputDecoration(
                    fillColor: Colors.transparent,
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    filled: true,
                  ),
                  items: state.itemUnits.map((unit) {
                    return DropdownMenuItem<int>(
                      value: unit.unit?.id,
                      child: Text(unit.unit?.name ?? 'بدون اسم'),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      final newItems = List<OfferItem>.from(_offer.offerItems);
                      newItems[index] = newItems[index].copyWith(itemUnitId: value);
                      _offer = _offer.copyWith(offerItems: newItems);
                    });
                  },
                ),
              );
            } else if (state is UnitsError) {
              return Text("خطأ: ${state.message}");
            }
            return const SizedBox();
          },
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        TextButton(
          style: TextButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
          onPressed: () => Navigator.of(context).pop(),
          child: Text(
            'إلغاء',
            style: TextStyle(fontSize: 16, color: Colors.grey[700]),
          ),
        ),
        const SizedBox(width: 10),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF1a7a74),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            elevation: 2,
          ),
          onPressed: _saveOffer,
          child: const Text(
            'حفظ العرض',
            style: TextStyle(fontSize: 16, color: Colors.white),
          ),
        ),
      ],
    );
  }

  void _saveOffer() {
    if (_formKey.currentState!.validate()) {
      if (_offer.offerItems.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('يرجى إضافة منتج واحد على الأقل'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      // التحقق من أن جميع المنتجات لها ID صحيح
      for (var i = 0; i < _offer.offerItems.length; i++) {
        final item = _offer.offerItems[i];
        if (item.itemId <= 0) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('يرجى اختيار منتج صحيح للعنصر ${i + 1}'),
              backgroundColor: Colors.red,
            ),
          );
          return;
        }
      }

      context.read<OffersBloc>().add(AddOfferEvent(_offer));

      Navigator.of(context).pop();
    }
  }

  void _addNewItem() {
    setState(() {
      final newItem = OfferItem(
        offerItemId: null,
        originalItemId: null,
        requiredQuantity: '1',
        itemId: 0,
        item: '',
        itemUnitId: null,
      );

      _offer = _offer.copyWith(
          offerItems: [..._offer.offerItems, newItem]
      );
    });
  }

  void _removeItem(int index) {
    setState(() {
      final newItems = List<OfferItem>.from(_offer.offerItems);
      final removedItem = newItems.removeAt(index);
      _offer = _offer.copyWith(offerItems: newItems);

      // تنظيف الـ Bloc إذا لم يعد المستخدم في المنتج
      if (removedItem.itemId > 0 && !_offer.offerItems.any((item) => item.itemId == removedItem.itemId)) {
        _unitBlocs[removedItem.itemId]?.close();
        _unitBlocs.remove(removedItem.itemId);
      }
    });
  }

  String _formatDate(DateTime date) {
    return "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
  }

  DateTime _parseDate(String dateString) {
    try {
      return DateTime.parse(dateString);
    } catch (e) {
      return DateTime.now();
    }
  }
}