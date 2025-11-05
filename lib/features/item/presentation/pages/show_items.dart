import 'dart:convert';

import 'package:admin/core/widgets/responsive_sized_box.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/strings/url.dart';
import '../../../../core/strings/colors.dart';
import '../../../../core/widgets/network_url_image_repair.dart';
import '../../../../core/widgets/responsive_padding.dart';
import '../../../unit/view/add_item_unit_screen.dart';
import '../../domain/entities/item_entity.dart';
import '../bloc/item_bloc/add_delete_update_item_bloc/add_delete_update_item_bloc.dart';
import '../bloc/item_bloc/add_delete_update_item_bloc/add_delete_update_item_event.dart';
import '../bloc/item_bloc/show_item_bloc/items_bloc.dart';
import '../bloc/item_bloc/show_item_bloc/items_event.dart';
import '../bloc/item_bloc/show_item_bloc/items_state.dart';
import '../bloc/item_bloc/show_one_item/one_item_bloc.dart';
import '../bloc/item_bloc/show_one_item/one_item_event.dart';
import '../bloc/item_bloc/show_one_item/one_item_state.dart';
import '../widgets/condtion_card.dart';
import '../widgets/info_card_item.dart';

class ShowItems extends StatefulWidget {
  const ShowItems({super.key});

  @override
  State<ShowItems> createState() => _ShowItemsState();
}

class _ShowItemsState extends State<ShowItems> {
  @override
  void initState() {
    context.read<ItemBloc>().add(GetAllItemEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () {
            showAddItemUnitDialog(context);
          },
          icon: const Icon(Icons.add),
          label: const Text('اضافة وحدة لمنتج'),
        ),
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: Text('المنتجات'),
        ),
        body: BlocBuilder<ItemBloc, ItemState>(
          builder: (context, state) {
            if (state is LoadingItemsState) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is LoadedItemsState) {
              print(state.item);
              return _buildItemsTable(state.item);
            } else if (state is ErrorItemsState) {
              return Center(child: Text(state.message));
            }
            return const Center(child: Text('لا يوجد بيانات'));
          },
        ),
      ),
    );
  }

  Widget _buildItemsTable(List<ItemEntities> items) {
    return Padding(
      padding: const EdgeInsets.all(18.0),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.white,
        ),
        clipBehavior: Clip.antiAlias,
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            return SingleChildScrollView(
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children: [
                    // Header
                    Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 8,
                        horizontal: 12,
                      ),
                      decoration: BoxDecoration(
                        color: colorApp.withOpacity(0.1),
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(8),
                          topRight: Radius.circular(8),
                        ),
                      ),
                      child: const Row(
                        children: [
                          Expanded(
                            flex: 1,
                            child: Text('    ', textAlign: TextAlign.center),
                          ),
                          Expanded(
                            flex: 2,
                            child: Text('الاسم', textAlign: TextAlign.center),
                          ),
                          // Expanded(
                          //   flex: 2,
                          //   child: Text('الوصف', textAlign: TextAlign.center),
                          // ),
                          // Expanded(
                          //   flex: 2,
                          //   child: Text('الكود', textAlign: TextAlign.center),
                          // ),
                          // Expanded(
                          //   flex: 2,
                          //   child: Text('الكمية', textAlign: TextAlign.center),
                          // ),
                          Expanded(
                            flex: 2,
                            child: Text(
                              'الاجراءات',
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Items
                    ...items
                        .map(
                          (item) => Container(
                            padding: const EdgeInsets.symmetric(
                              vertical: 8,
                              horizontal: 12,
                            ),
                            decoration: BoxDecoration(
                              border: Border(
                                top: BorderSide(color: Colors.grey.shade300),
                              ),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: Text(
                                    "#${item.id.toString()}",
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                                // Container(
                                //   height: 40,width: 30,
                                //   child: Image.network(
                                //       "${BASE_URL}showItemImage/${item.id}",
                                //
                                //       errorBuilder: (context, error, stackTrace) {
                                //         print(error);
                                //         print(getImageUrl(BASE_URL, item.image));
                                //         return Center(child: Text('صورة غير متوفرة',
                                //             style: TextStyle(color: Colors.grey)));}
                                //
                                //   ),
                                // ),
                                Expanded(
                                  flex: 2,
                                  child: Text(
                                    item.name.toString(),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                                // Expanded(
                                //   flex: 2,
                                //   child: Text(
                                //     item.code.toString(),
                                //     textAlign: TextAlign.center,
                                //   ),
                                // ),
                                // Expanded(
                                //   flex: 2,
                                //   child: Text(
                                //     item.description.toString(),
                                //     textAlign: TextAlign.center,
                                //   ),
                                // ),
                                // Expanded(
                                //   flex: 2,
                                //   child: Text(
                                //     item.totalAvailableQuantity.toString(),
                                //     textAlign: TextAlign.center,
                                //   ),
                                // ),
                                Expanded(
                                  flex: 2,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      IconButton(
                                        onPressed: () {
                                          context.read<OneItemBloc>().add(
                                            GetOneItemEvent(item.id!),
                                          );

                                          _showItemDetailsDialog(context);
                                        },
                                        icon: Icon(
                                          Icons.remove_red_eye_outlined,
                                          color: Colors.grey,
                                          size: 20,
                                        ),
                                      ),
                                      IconButton(
                                        onPressed: () {
                                          context
                                              .read<AddDeleteUpdateItemBloc>()
                                              .add(
                                                DeleteItemEvent(id: item.id!),
                                              );
                                          context.read<ItemBloc>().add(
                                            GetAllItemEvent(),
                                          );
                                        },
                                        icon: Icon(
                                          Icons.delete_outline_outlined,
                                          color: Colors.red,
                                          size: 20,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                        .toList(),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  void _showItemDetailsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) {
        return BlocBuilder<OneItemBloc, OneItemState>(
          builder: (context, state) {
            if (state is LoadingItemState) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is ErrorItemState) {
              return AlertDialog(
                content: Text("حدث خطأ: ${state.message}"),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text("إغلاق"),
                  ),
                ],
              );
            } else if (state is LoadedItemState) {
              final item = state.item;
              final temp = item.storageConditions?.temperature;
              final env = item.storageConditions?.environment;

              return Directionality(
                textDirection: TextDirection.rtl,
                child: Dialog(
                  elevation: 8,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Container(
                    constraints: BoxConstraints(maxWidth: 1000),
                    padding: EdgeInsets.all(24),
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 180,
                                height: 180,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: Colors.grey[100],
                                  border: Border.all(color: Colors.grey[300]!),
                                ),
                                child: item.image != null
                                    ? ClipRRect(
                                        borderRadius: BorderRadius.circular(10),
                                        child: Image.network(
                                          "${BASE_URL}showItemImage/${item.id}",
                                          fit: BoxFit.cover,

                                          errorBuilder:
                                              (context, error, stackTrace) {
                                                print(error);
                                                print(
                                                  getImageUrl(
                                                    BASE_URL,
                                                    item.image,
                                                  ),
                                                );
                                                return Center(
                                                  child: Text(
                                                    'صورة غير متوفرة',
                                                    style: TextStyle(
                                                      color: Colors.grey,
                                                    ),
                                                  ),
                                                );
                                              },
                                        ),
                                      )
                                    : Center(
                                        child: Text(
                                          'لا توجد صورة',
                                          style: TextStyle(color: Colors.grey),
                                        ),
                                      ),
                              ),
                              SizedBox(width: 25),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.name ?? 'غير معروف',
                                      style: TextStyle(
                                        fontSize: 22,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    SizedBox(height: 10),
                                    Text(
                                      item.description ?? 'لا يوجد وصف',
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: Colors.grey[700],
                                      ),
                                    ),
                                    SizedBox(height: 20),

                                    Wrap(
                                      spacing: 20,
                                      runSpacing: 15,
                                      children: [
                                        buildInfoCard(
                                          icon: Icons.qr_code,
                                          title: 'كود المنتج',
                                          value: item.code ?? 'غير متوفر',
                                        ),
                                        buildInfoCard(
                                          icon: Icons.barcode_reader,
                                          title: 'الباركود',
                                          value: item.barcode ?? 'غير متوفر',
                                        ),
                                        buildInfoCard(
                                          icon: Icons.scale,
                                          title: 'الوحدة الأساسية',
                                          value:
                                              item.baseUnitName ?? 'غير معروف',
                                        ),
                                        buildInfoCard(
                                          icon: Icons.business,
                                          title: 'المورد',
                                          value:
                                              item.supplierName ?? 'غير معروف',
                                        ),
                                        buildInfoCard(
                                          icon: Icons.attach_money,
                                          title: 'سعر البيع',
                                          value:
                                              item.sellingPrice ?? 'غير معروف',
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 25),

                          Container(
                            padding: EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: Colors.grey[50],
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.grey[200]!),
                            ),
                            child: Wrap(
                              spacing: 97,
                              runSpacing: 15,

                              children: [
                                Text(
                                  'معلومات المخزون',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF007E8D),
                                  ),
                                ),
                                SizedBox(height: 20),

                                buildStockInfoBox(
                                  title: 'الكمية المتاحة',
                                  value:
                                      item.totalAvailableQuantity?.toString() ??
                                      '0',
                                  color: Color(0xFF007E8D),
                                ),
                                buildStockInfoBox(
                                  title: 'الحد الأدنى',
                                  value: item.minimumStockLevel ?? 'غير معروف',
                                  color: Colors.orange[800]!,
                                ),
                                buildStockInfoBox(
                                  title: 'الحد الأقصى',
                                  value: item.maximumStockLevel ?? 'غير معروف',
                                  color: Colors.green[700]!,
                                ),
                              ],
                            ),
                          ),

                          SizedBox(height: 25),

                          if (item.storageConditions != null) ...[
                            Container(
                              padding: EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                color: Colors.grey[50],
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: Colors.grey[200]!),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'شروط التخزين',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF007E8D),
                                    ),
                                  ),
                                  SizedBox(height: 15),

                                  Wrap(
                                    spacing: 27,
                                    runSpacing: 15,
                                    children: [
                                      if (temp?.min != null)
                                        buildConditionCard(
                                          icon: Icons.thermostat,
                                          label: 'الحرارة الدنيا',
                                          value: '${temp!.min}°C',
                                          color: Colors.blue,
                                        ),

                                      if (temp?.max != null)
                                        buildConditionCard(
                                          icon: Icons.thermostat_outlined,
                                          label: 'الحرارة القصوى',
                                          value: '${temp!.max}°C',
                                          color: Colors.redAccent,
                                        ),

                                      if (env?.requiresVentilation != null)
                                        buildConditionCard(
                                          icon: Icons.air,
                                          label: 'التهوية',
                                          value: env!.requiresVentilation == "1"
                                              ? 'مطلوبة'
                                              : 'غير مطلوبة',
                                          color: env.requiresVentilation == "1"
                                              ? Colors.green
                                              : Colors.grey,
                                        ),

                                      if (env?.requiresShade != null)
                                        buildConditionCard(
                                          icon: Icons.wb_shade,
                                          label: 'الظل',
                                          value: env!.requiresShade == "1"
                                              ? 'مطلوب'
                                              : 'غير مطلوب',
                                          color: env.requiresShade == "1"
                                              ? Colors.green
                                              : Colors.grey,
                                        ),

                                      if (env?.requiresDarkness != null)
                                        buildConditionCard(
                                          icon: Icons.dark_mode,
                                          label: 'الظلام',
                                          value: env!.requiresDarkness == "1"
                                              ? 'مطلوب'
                                              : 'غير مطلوب',
                                          color: env.requiresDarkness == "1"
                                              ? Colors.green
                                              : Colors.grey,
                                        ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 25),
                          ],

                          // Center(
                          //   child: ElevatedButton(
                          //     style: ElevatedButton.styleFrom(
                          //       padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                          //       backgroundColor: Color(0xFF007E8D),
                          //       shape: RoundedRectangleBorder(
                          //         borderRadius: BorderRadius.circular(10),
                          //       ),
                          //     ),
                          //     onPressed: () => Navigator.of(context).pop(),
                          //     child: Text(
                          //       "إغلاق",
                          //       style: TextStyle(
                          //         fontSize: 18,
                          //         color: Colors.white,
                          //       ),
                          //     ),
                          //   ),
                          // ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }
            return Center(child: Text('لا توجد بيانات'));
          },
        );
      },
    );
  }

  Widget buildStockInfoBox({
    required String title,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 5),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
