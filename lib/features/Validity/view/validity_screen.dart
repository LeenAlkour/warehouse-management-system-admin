import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart' show DateFormat;

import '../../../core/strings/colors.dart';
import '../expired_bloc/expired_bloc.dart';
import '../expired_bloc/expired_event.dart';
import '../expired_bloc/expired_state.dart';
import '../expired_soon_bloc/expired_soon_bloc.dart'
    show ExpiredSoonBloc;
import '../expired_soon_bloc/expired_soon_event.dart';
import '../expired_soon_bloc/expired_soon_state.dart';

class ValidityScreen extends StatefulWidget {
  const ValidityScreen({super.key});

  @override
  State<ValidityScreen> createState() => _ValidityScreenState();
}

class _ValidityScreenState extends State<ValidityScreen> {
  int _currentIndex = 0;
  final TextEditingController _daysController = TextEditingController();

  @override
  void initState() {
    context.read<ExpiredBloc>().add(FetchExpiredEvent());
    final days = int.tryParse(_daysController.text) ?? 30;
    context.read<ExpiredSoonBloc>().add(FetchExpiredSoonEvent(days));

    super.initState();
    _daysController.text = '30';
    _fetchData();
  }

  void _fetchData() {
    if (_currentIndex == 1) {
      final days = int.tryParse(_daysController.text) ?? 30;
      context.read<ExpiredSoonBloc>().add(FetchExpiredSoonEvent(days));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            children: [
              _buildTabBar(),
              const SizedBox(height: 20),

              if (_currentIndex == 1) _buildDaysFilter(),

              const SizedBox(height: 16),
              _buildOrderList(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDaysFilter() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'عرض المنتجات التي ستنتهي صلاحيتها خلال',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 60,
            child: TextField(
              controller: _daysController,
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),
          const SizedBox(width: 8),
          const Text('يوم', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(width: 12),
          ElevatedButton(
            onPressed: () {
              context.read<ExpiredSoonBloc>().add(
                FetchExpiredSoonEvent(int.parse(_daysController.text)),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).primaryColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20),
            ),
            child: const Text('تطبيق', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(50),
      ),
      padding: const EdgeInsets.all(4),
      child: Row(
        children: [
          Expanded(
            child: InkWell(
              onTap: () => setState(() => _currentIndex = 0),
              borderRadius: BorderRadius.circular(50),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: _currentIndex == 0
                      ? Theme.of(context).primaryColor
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Center(
                  child: Text(
                    'المواد المنتهية الصلاحية',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: _currentIndex == 0
                          ? Colors.white
                          : Colors.grey[700],
                    ),
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: InkWell(
              onTap: () => setState(() => _currentIndex = 1),
              borderRadius: BorderRadius.circular(50),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: _currentIndex == 1
                      ? Theme.of(context).primaryColor
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Center(
                  child: Text(
                    'المواد التي ستنتهي صلاحيتها',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: _currentIndex == 1
                          ? Colors.white
                          : Colors.grey[700],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderList() {
    if (_currentIndex == 0) {
      return BlocBuilder<ExpiredBloc, ExpiredState>(
        builder: (context, state) {
          if (state is ExpiredStateLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ExpiredStateLoaded) {
            if (state.expired.isEmpty) {
              return const Center(child: Text('لا توجد مواد منتهية الصلاحية'));
            }
            return Container(decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(8),
            ),
              child: LayoutBuilder(
                builder:(BuildContext context, BoxConstraints constraints) {
                  return
                  SingleChildScrollView(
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

                        columns: const [
                          DataColumn(
                            label: Expanded(
                              flex: 1,
                              child: Text('', textAlign: TextAlign.center),
                            ),
                            numeric: true,
                          ),
                          DataColumn(
                            label: Expanded(
                              flex: 2,
                              child: Text('الكود', textAlign: TextAlign.center),
                            ),
                          ),
                          DataColumn(
                            label: Expanded(
                              flex: 3,
                              child: Text('الصنف', textAlign: TextAlign.center),
                            ),
                          ),
                          DataColumn(
                            label: Expanded(
                              flex: 2,
                              child: Text('الكمية', textAlign: TextAlign.center),
                            ),
                            numeric: true,
                          ),
                          DataColumn(
                            label: Expanded(
                              flex: 2,
                              child: Text('انتهاء الصلاحية', textAlign: TextAlign.center),
                            ),
                          ),
                          DataColumn(
                            label: Expanded(
                              flex: 2,
                              child: Text('المورد', textAlign: TextAlign.center),
                            ),
                          ),
                        ],

                        rows: state.expired.map((item) {
                          return DataRow(

                            cells: [
                              DataCell(
                                Container(
                                  alignment: Alignment.center,
                                  child: Text(
                                    '${item.itemId}',
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ),
                              DataCell(
                                Container(
                                  alignment: Alignment.center,
                                  child: Text(
                                    item.itemCode ?? '---',
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ),
                              DataCell(
                                Container(
                                  alignment: Alignment.center,
                                  child: Text(
                                    item.itemName ?? '---',
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ),
                              DataCell(
                                Container(
                                  alignment: Alignment.center,
                                  child: Text(
                                    '${item.quantityInBatch ?? 0}',
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ),
                              DataCell(
                                Container(
                                  alignment: Alignment.center,
                                  child: Text(
                                    _formatDate(item.expiryDate),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ),
                              DataCell(
                                Container(
                                  alignment: Alignment.center,
                                  child: Text(
                                    item.supplierName ?? '---',
                                    textAlign: TextAlign.center,
                                  ),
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
          } else if (state is ExpiredStateError) {
            return Center(child: Text(state.message));
          } else {
            return const Center(child: Text('لا توجد بيانات'));
          }
        },
      );
    } else {
      return BlocBuilder<ExpiredSoonBloc, ExpiredSoonState>(
        builder: (context, state) {
          if (state is ExpiredSoonStateLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ExpiredSoonStateLoaded) {
            if (state.expiredSoon.isEmpty) {
              return Center(
                child: Text(
                  'لا توجد مواد ستنتهي صلاحيتها خلال ${_daysController.text} يوم',
                  style: const TextStyle(fontSize: 16),
                ),
              );
            }

            return Directionality(textDirection: TextDirection.rtl,
              child: Padding(
                padding: const EdgeInsets.all(18.0),
                child: Container(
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
                              (_) => colorApp.withOpacity(0.1),
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            headingTextStyle: const TextStyle(fontSize: 16),
                            dataRowColor: MaterialStateColor.resolveWith((
                              states,
                            ) {
                              return states.contains(MaterialState.selected)
                                  ? colorApp.withOpacity(0.1)
                                  : Colors.white;
                            }),
                            dataTextStyle: const TextStyle(
                              fontSize: 14,
                              color: Colors.black87,
                            ),
                            columnSpacing: 24,
                            horizontalMargin: 16,
                            columns:  [
                              DataColumn(
                                label: Text('', ),
                                numeric: true,
                              ),
                              DataColumn(
                                label: Text('الكود',),
                              ),
                              DataColumn(
                                label: Text('الصنف',),
                              ),
                              DataColumn(
                                label: Text(
                                  'الكمية',

                                ),
                                numeric: true,
                              ),
                              DataColumn(
                                label: Text(
                                  'انتهاء الصلاحية',
                                ),
                              ),
                              DataColumn(
                                label: Text(
                                  'المورد',
                                ),
                              ),
                            ],
                            rows: state.expiredSoon.asMap().entries.map((entry) {
                              final index = entry.key;
                              final item = entry.value;

                              return DataRow(
                                cells: [
                                  DataCell(Text('#${index + 1}')),
                                  DataCell(
                                    Text(item.itemCode ?? '---'),
                                  ),
                                  DataCell(
                                    Text(item.itemName ?? '---'),
                                  ),

                                  DataCell(
                                    Text('${item.quantityInBatch ?? 0}'),
                                  ),
                                  DataCell(
                                    Text(_formatDate(item.expiryDate)),
                                  ),


                                  DataCell(
                                    Text(item.supplierName ?? '---'),
                                  ),
                                ],
                              );
                            }).toList(),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            );
          } else if (state is ExpiredSoonStateError) {
            return Center(
              child: Text(
                state.message,
                style: const TextStyle(fontSize: 16, color: Colors.red),
                textAlign: TextAlign.center,
              ),
            );
          } else {
            return const Center(
              child: Text('لا توجد بيانات', style: TextStyle(fontSize: 16)),
            );
          }
        },
      );
    }
  }

  String _formatDate(String? dateString) {
    if (dateString == null || dateString.isEmpty) return '---';

    try {
      // إذا كان التاريخ بصيغة String جاهزة للعرض
      return dateString;

      // أو إذا كنت تريد تحويله من صيغة إلى أخرى
      // DateTime parsedDate = DateTime.parse(dateString);
      // return DateFormat('yyyy-MM-dd').format(parsedDate);
    } catch (e) {
      return dateString; // أو return 'تاريخ غير صالح';
    }
  }
}
