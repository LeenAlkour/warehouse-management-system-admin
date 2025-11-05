import 'package:admin/features/item/presentation/widgets/stock_info_box.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/strings/url.dart';
import '../../../../core/widgets/network_url_image_repair.dart';
import '../bloc/item_bloc/show_one_item/one_item_bloc.dart';
import '../bloc/item_bloc/show_one_item/one_item_state.dart';
import 'condtion_card.dart';
import 'info_card_item.dart';
void showItemDetailsDialog(BuildContext context) {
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
