import 'package:admin/core/widgets/responsive_padding.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/strings/url.dart';
import '../../../../core/strings/colors.dart';
import '../../../../core/widgets/network_url_image_repair.dart';
import '../../../item/presentation/bloc/item_bloc/add_delete_update_item_bloc/add_delete_update_item_bloc.dart';
import '../../../item/presentation/bloc/item_bloc/add_delete_update_item_bloc/add_delete_update_item_event.dart';
import '../../../item/presentation/bloc/item_bloc/show_item_bloc/items_bloc.dart';
import '../../../item/presentation/bloc/item_bloc/show_item_bloc/items_event.dart';
import '../../../item/presentation/bloc/item_bloc/show_one_item/one_item_bloc.dart';
import '../../../item/presentation/bloc/item_bloc/show_one_item/one_item_event.dart';
import '../../../item/presentation/bloc/item_bloc/show_one_item/one_item_state.dart';
import '../../../item/presentation/widgets/condtion_card.dart';
import '../../../item/presentation/widgets/dialog_det.dart';
import '../../../item/presentation/widgets/info_card_item.dart';
import '../../../item/presentation/widgets/stock_info_box.dart';
import '../../domain/entities/item_supplier_entity.dart';
import '../bloc/items_supplier/items_supplier_bloc.dart';
import '../bloc/items_supplier/items_supplier_event.dart';
import '../bloc/items_supplier/items_supplier_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/purchase_order/purchase_order_bloc.dart';
import '../bloc/purchase_order/purchase_order_event.dart';
import '../bloc/purchase_order/purchase_order_state.dart';
import 'create_purchase_dialog.dart';

class SupplierItemsPage extends StatefulWidget {
  final int supplierId;
  final String supplierName;

  const SupplierItemsPage({
    super.key,
    required this.supplierId,
    required this.supplierName,
  });

  @override
  State<SupplierItemsPage> createState() => _SupplierItemsPageState();
}

class _SupplierItemsPageState extends State<SupplierItemsPage> {
  int? selectedCategoryId;
  Set<int> selectedItems = {};
  bool isSelectionMode = false;

  @override
  void initState() {
    BlocProvider.of<ItemsSupplierBloc>(
      context,
    ).add(LoadItemsEvent(supplierId: widget.supplierId));
    super.initState();
  }

  void toggleItemSelection(int itemId) {
    setState(() {
      if (selectedItems.contains(itemId)) {
        selectedItems.remove(itemId);
        if (selectedItems.isEmpty) isSelectionMode = false;
      } else {
        selectedItems.add(itemId);
        isSelectionMode = true;
      }
    });
  }

  void clearSelection() {
    setState(() {
      selectedItems.clear();
      isSelectionMode = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: Text('منتجات ${widget.supplierName}'),

        ),
        floatingActionButton: isSelectionMode
            ? FloatingActionButton.extended(
                onPressed: () {
                  if (selectedItems.isNotEmpty) {
                    showCreateOrderDialog(
                      supplierId: widget.supplierId,
                      supplierName: widget.supplierName,
                      selectedItems: selectedItems.toList(),
                      items:
                      BlocProvider.of<ItemsSupplierBloc>(context).state
                      is ItemLoaded
                          ? (BlocProvider.of<ItemsSupplierBloc>(
                        context,
                      ).state
                      as ItemLoaded)
                          .items
                          : [], context: context,
                    );
                  }
                },
                icon: const Icon(Icons.add_shopping_cart),
                label: const Text('إنشاء طلبية'),
              )
            : null,
        body: BlocBuilder<ItemsSupplierBloc, ItemsSupplierState>(
          builder: (context, state) {
            if (state is ItemLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is ItemLoaded) {
              if(state.items.isEmpty){
                return Center(child:  Text(
                  'لا يوجد منتجات ',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey,
                  ),
                ),)
;              }
              return Directionality(
                textDirection: TextDirection.rtl,
                child: _buildItemsTable(state.items),
              );
            } else if (state is ItemError) {
              return Center(child: Text(state.message));
            }
            return const Center(child: Text('لا يوجد بيانات'));
          },
        ),
      ),
    );
  }

  //
  Widget _buildItemsTable(List<ItemSupplierEntity> items) {
    return Container(
      decoration: BoxDecoration(
      border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(8),
      ),
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: ConstrainedBox(
            constraints: BoxConstraints(
            minWidth: constraints.maxWidth,

          ),
            child: DataTable(
              headingRowColor: MaterialStateColor.resolveWith(
                    (_) =>  colorApp.withOpacity(0.1),
              ),
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
              headingTextStyle: const TextStyle(

                fontSize: 16,

              ),
              dataRowColor: MaterialStateColor.resolveWith((states) {
                return states.contains(MaterialState.selected)
                    ?  colorApp.withOpacity(0.1)
                    : Colors.white;
              }),
              dataTextStyle: const TextStyle(fontSize: 14, color: Colors.black87),
              columnSpacing: 24,
              horizontalMargin: 16,
              columns: [
                const DataColumn(label: Text('الاسم')),
                const DataColumn(label: Text('الكود')),
                const DataColumn(label: Text('الوصف')),
                const DataColumn(label: Text('التكلفة')),
                const DataColumn(label: Text('الاجراءات')),
              ],
              rows: items.map((item) {
                final isSelected = selectedItems.contains(item.id);
                return DataRow(
                  selected: isSelected,
                  onSelectChanged: (_) => toggleItemSelection(item.id!),
                  cells: [
                    DataCell(Text( softWrap: true,
                        maxLines: 2,
                        overflow: TextOverflow.visible,item.name ?? '')),
                    DataCell(Text( softWrap: true,
                        maxLines: 2,
                        overflow: TextOverflow.visible,item.code ?? '')),
                    DataCell(Text( softWrap: true,
                        maxLines: 2,
                        overflow: TextOverflow.visible,item.description ?? '')),

                    DataCell(Text( softWrap: true,
                        maxLines: 2,
                        overflow: TextOverflow.visible,item.averageCost?.toString() ?? '0')), DataCell(
                      Row(
                        children: [IconButton(onPressed: (){
                          context.read<OneItemBloc>().add(
                            GetOneItemEvent(item.id!),
                          );

                          showItemDetailsDialog(context);
                        }, icon:
                        Icon(Icons.remove_red_eye_outlined,color: Colors.grey,
                          size: 20,)),
                          IconButton(onPressed: (){
                            context.read<AddDeleteUpdateItemBloc>().add(DeleteItemEvent(id:item.id!, ));
                            context.read<ItemBloc>().add(GetAllItemEvent());

                          }, icon:
                          Icon(Icons.delete_outline_outlined,color: Colors.red,
                            size: 20,)),
                        ],
                      ),
                    ),

                  ],
                );
              }).toList(),
            ),
          ),
        );
        },

      ),
    );
  }
}

void showCreateOrderDialog({
  required BuildContext context,
  required int supplierId,
  required String supplierName,
  required List<int> selectedItems,
  required List<ItemSupplierEntity> items,
}) {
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
          child: CreatePurchaseDialog(
            supplierId: supplierId,
            supplierName: supplierName,
            selectedItems: selectedItems,
            items: items,
          ),
        ),
      );
    },
  );

}
