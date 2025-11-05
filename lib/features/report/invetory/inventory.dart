import 'package:admin/imports.dart' hide State;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:intl/intl.dart' show DateFormat;


// الثوابت والمتغيرات العامة


// نموذج بيانات حركة المخزون
class StockMovement {
  final String type;
  final int id;
  final String movementDate;
  final int itemId;
  final String itemName;
  final String itemCode;
  final String quantity;
  final String price;
  final String? expiryDate;
  final String? productionDate;
  final String availableQuantity;
  final String? documentNumber;
  final String? receiptDate;
  final String partnerName;
  final int partnerId;
  final String partnerType;
  final String sourceType;

  StockMovement({
    required this.type,
    required this.id,
    required this.movementDate,
    required this.itemId,
    required this.itemName,
    required this.itemCode,
    required this.quantity,
    required this.price,
    this.expiryDate,
    this.productionDate,
    required this.availableQuantity,
    this.documentNumber,
    this.receiptDate,
    required this.partnerName,
    required this.partnerId,
    required this.partnerType,
    required this.sourceType,
  });

  factory StockMovement.fromJson(Map<String, dynamic> json) {
    return StockMovement(
      type: json['type'],
      id: json['id'],
      movementDate: json['movement_date'],
      itemId: json['item_id'],
      itemName: json['item_name'],
      itemCode: json['item_code'],
      quantity: json['quantity'],
      price: json['price'],
      expiryDate: json['expiry_date'],
      productionDate: json['production_date'],
      availableQuantity: json['available_quantity'],
      documentNumber: json['document_number'],
      receiptDate: json['receipt_date'],
      partnerName: json['partner_name'],
      partnerId: json['partner_id'],
      partnerType: json['partner_type'],
      sourceType: json['source_type'],
    );
  }
}

// نموذج الاستجابة من الخادم
class StockMovementResponse {
  final bool success;
  final List<StockMovement> data;

  StockMovementResponse({
    required this.success,
    required this.data,
  });

  factory StockMovementResponse.fromJson(Map<String, dynamic> json) {
    var list = json['data'] as List;
    List<StockMovement> movementsList = list.map((i) => StockMovement.fromJson(i)).toList();

    return StockMovementResponse(
      success: json['success'],
      data: movementsList,
    );
  }
}

// أحداث الـ Bloc
abstract class StockMovementEvent {}

class FetchStockMovementsEvent extends StockMovementEvent {
  final Map<String, dynamic> filters;

  FetchStockMovementsEvent({this.filters = const {}});
}

// حالات الـ Bloc
abstract class StockMovementState {}

class StockMovementInitial extends StockMovementState {}

class StockMovementLoading extends StockMovementState {}

class StockMovementLoaded extends StockMovementState {
  final StockMovementResponse stockMovementResponse;

  StockMovementLoaded({required this.stockMovementResponse});
}

class StockMovementError extends StockMovementState {
  final String message;

  StockMovementError({required this.message});
}

// الـ Bloc
class StockMovementBloc extends Bloc<StockMovementEvent, StockMovementState> {
  StockMovementBloc() : super(StockMovementInitial()) {
    on<FetchStockMovementsEvent>(_onFetchStockMovements);
  }

  Future<void> _onFetchStockMovements(
      FetchStockMovementsEvent event,
      Emitter<StockMovementState> emit,
      ) async {
    emit(StockMovementLoading());
    final now = DateTime.now();
    final sevenDaysAgo = now.subtract(Duration(days: 7));

    // تنسيق التواريخ بصيغة YYYY-MM-DD
    final DateFormat formatter = DateFormat('yyyy-MM-dd');
    final String fromDate = formatter.format(sevenDaysAgo);
    final String toDate = formatter.format(now);
    try {
      final response = await http.post(
        Uri.parse("${BASE_URL}reports/inventory/movements"),
        headers: header,
        body: jsonEncode({
          "from": fromDate,
          "to": toDate
        }),
      );
      print("${response.statusCode}------------------------------movements");

      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        final stockMovementResponse = StockMovementResponse.fromJson(jsonResponse);
        emit(StockMovementLoaded(stockMovementResponse: stockMovementResponse));
      } else {
        emit(StockMovementError(message: 'فشل في جلب البيانات: ${response.statusCode}'));
      }
    } catch (e) {
      emit(StockMovementError(message: 'حدث خطأ: $e'));
    }
  }
}

// واجهة المستخدم
class StockMovementsScreen extends StatefulWidget {
  const StockMovementsScreen({super.key});

  @override
  State<StockMovementsScreen> createState() => _StockMovementsScreenState();
}

class _StockMovementsScreenState extends State<StockMovementsScreen> {


  @override
  void initState() {
    _fetchData();
    super.initState();
  }

  void _fetchData() {
    context.read<StockMovementBloc>().add(FetchStockMovementsEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StockMovementBloc, StockMovementState>(
      builder: (context, state) {
        if (state is StockMovementLoading) {
          return _buildLoadingState();
        } else if (state is StockMovementError) {
          return _buildErrorState(state.message, context);
        } else if (state is StockMovementLoaded) {
          return StockMovementsTable(
            movements: state.stockMovementResponse.data,
            primaryColor: Colors.blue, // استبدل بـ colorApp
            cardColor: Colors.white,
            textColor: Colors.black,
          );
        }
        return _buildInitialState(context);
      },
    );
  }

  Widget _buildLoadingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(),
          const SizedBox(height: 16),
          const Text('جاري تحميل حركات المخزون...',
              style: TextStyle(fontSize: 16, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildErrorState(String message, BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(message,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14, color: Colors.grey)),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              _fetchData();
            },
            style: ElevatedButton.styleFrom(
              foregroundColor: Colors.white,
            ),
            child: const Text('إعادة المحاولة'),
          ),
        ],
      ),
    );
  }

  Widget _buildInitialState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('لا توجد بيانات'),
          const SizedBox(height: 8),
          ElevatedButton(
            onPressed: () {
              _fetchData();
            },
            style: ElevatedButton.styleFrom(
              foregroundColor: Colors.white,
            ),
            child: const Text('تحميل'),
          ),
        ],
      ),
    );
  }
}

class StockMovementsTable extends StatelessWidget {
  final List<StockMovement> movements;
  final Color primaryColor;
  final Color cardColor;
  final Color textColor;

  const StockMovementsTable({
    super.key,
    required this.movements,
    required this.primaryColor,
    required this.cardColor,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    if (movements.isEmpty) {
      return Center(
        child: const Text('لا توجد حركات',
            style: TextStyle(fontSize: 16, color: Colors.grey)),
      );
    }

    return Directionality(
      textDirection: TextDirection.rtl,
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

                      const DataColumn(label: Text('  ')),
                      const DataColumn(label: Text('الصنف')),
                      const DataColumn(label: Text('الكود')),

                      const DataColumn(label: Text('الكمية')),
                      const DataColumn(label: Text('السعر')),
                      const DataColumn(label: Text('الكمية المتاحة')),
                      const DataColumn(label: Text('المورد')),
                      const DataColumn(label: Text('النوع')),
                      const DataColumn(label: Text('التاريخ')),
                      const DataColumn(label: Text(' الحركة')),
                    ],
                    rows: movements.map((movement) {
                      return DataRow(
                        cells: [

                          DataCell(Text("${movement.id.toString()}#")),
                          DataCell(Text(movement.itemName)),
                          DataCell(Text(movement.itemCode)),

                          DataCell(Text(movement.quantity)),
                          DataCell(Text(movement.price)),
                          DataCell(Text(movement.availableQuantity)),
                          DataCell(Text(movement.partnerName)),
                          DataCell(Text(
                            movement.type == 'incoming' ? 'وارد' : 'منصرف',

                          )),
                          DataCell(Text(movement.movementDate)),
                          DataCell(Text(translateSourceType(movement.sourceType))),
                        ],
                      );
                    }).toList(),
                  ),
                ),
              );
            }
          ),
        ),
      ),
    );
  }
}
String translateSourceType(String sourceType) {
  switch (sourceType) {
    case 'purchase_receipt':
      return 'طلبية';
    case 'offer':
      return 'عرض';
    case 'order':
      return 'شراء';
    default:
      return sourceType; // إرجاع القيمة الأصلية إذا لم تكن معروفة
  }
}