import 'package:equatable/equatable.dart';

class Stocktake extends Equatable {
  final int id;
  final DateTime requestedAt;
  final String type;
  final String status;
  final String notes;
  final String scheduleFrequency;
  final int scheduleInterval;
  final DateTime scheduledAt;
  final bool isActive;
  final DateTime? completedAt;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<StocktakeDetail> details;

  const Stocktake({
    required this.id,
    required this.requestedAt,
    required this.type,
    required this.status,
    required this.notes,
    required this.scheduleFrequency,
    required this.scheduleInterval,
    required this.scheduledAt,
    required this.isActive,
    this.completedAt,
    required this.createdAt,
    required this.updatedAt,
    required this.details,
  });

  factory Stocktake.fromJson(Map<String, dynamic> json) => Stocktake(
    id: json['id'] as int? ?? 0,
    requestedAt: DateTime.tryParse(json['requested_at'] as String? ?? '') ?? DateTime.now(),
    type: json['type'] as String? ?? '',
    status: json['status'] as String? ?? '',
    notes: json['notes'] as String? ?? '',
    scheduleFrequency: json['schedule_frequency'] as String? ?? '',
    scheduleInterval: json['schedule_interval'] as int? ?? 0,
    scheduledAt: DateTime.tryParse(json['scheduled_at'] as String? ?? '') ?? DateTime.now(),
    isActive: json['is_active'] as bool? ?? false,
    completedAt: json['completed_at'] == null
        ? null
        : DateTime.tryParse(json['completed_at'] as String),
    createdAt: DateTime.tryParse(json['created_at'] as String? ?? '') ?? DateTime.now(),
    updatedAt: DateTime.tryParse(json['updated_at'] as String? ?? '') ?? DateTime.now(),
    details: json['details'] == null
        ? []
        : List<StocktakeDetail>.from(
      (json['details'] as List).map(
            (x) => StocktakeDetail.fromJson(x as Map<String, dynamic>),
      ),
    ),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'requested_at': requestedAt.toIso8601String(),
    'type': type,
    'status': status,
    'notes': notes,
    'schedule_frequency': scheduleFrequency,
    'schedule_interval': scheduleInterval,
    'scheduled_at': scheduledAt.toIso8601String(),
    'is_active': isActive,
    'completed_at': completedAt?.toIso8601String(),
    'created_at': createdAt.toIso8601String(),
    'updated_at': updatedAt.toIso8601String(),
    'details': List<dynamic>.from(details.map((x) => x.toJson())),
  };

  @override
  List<Object?> get props => [
    id,
    requestedAt,
    type,
    status,
    notes,
    scheduleFrequency,
    scheduleInterval,
    scheduledAt,
    isActive,
    completedAt,
    createdAt,
    updatedAt,
    details,
  ];
}

class StocktakeDetail extends Equatable {
  final int id;
  final int stocktakeId;
  final int itemId;
  final int expectedQuantity;
  final double countedQuantity;
  final double discrepancy;
  final DateTime createdAt;
  final DateTime updatedAt;
  final Item item;

  const StocktakeDetail({
    required this.id,
    required this.stocktakeId,
    required this.itemId,
    required this.expectedQuantity,
    required this.countedQuantity,
    required this.discrepancy,
    required this.createdAt,
    required this.updatedAt,
    required this.item,
  });

  factory StocktakeDetail.fromJson(Map<String, dynamic> json) => StocktakeDetail(
    id: json['id'] as int? ?? 0,
    stocktakeId: json['stocktake_id'] as int? ?? 0,
    itemId: json['item_id'] as int? ?? 0,
    expectedQuantity: json['expected_quantity'] as int? ?? 0,
    countedQuantity: json['counted_quantity'] as double? ?? 0,
    discrepancy: json['discrepancy'] as double? ?? 0,
    createdAt: DateTime.tryParse(json['created_at'] as String? ?? '') ?? DateTime.now(),
    updatedAt: DateTime.tryParse(json['updated_at'] as String? ?? '') ?? DateTime.now(),
    item: Item.fromJson(json['item'] as Map<String, dynamic>),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'stocktake_id': stocktakeId,
    'item_id': itemId,
    'expected_quantity': expectedQuantity,
    'counted_quantity': countedQuantity,
    'discrepancy': discrepancy,
    'created_at': createdAt.toIso8601String(),
    'updated_at': updatedAt.toIso8601String(),
    'item': item.toJson(),
  };

  @override
  List<Object?> get props => [
    id,
    stocktakeId,
    itemId,
    expectedQuantity,
    countedQuantity,
    discrepancy,
    createdAt,
    updatedAt,
    item,
  ];
}

class Item extends Equatable {
  final int id;
  final String name;
  final String code;

  const Item({
    required this.id,
    required this.name,
    required this.code,
  });

  factory Item.fromJson(Map<String, dynamic> json) => Item(
    id: json['id'] as int? ?? 0,
    name: json['name'] as String? ?? '',
    code: json['code'] as String? ?? '',
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'code': code,
  };

  @override
  List<Object?> get props => [id, name, code];
}