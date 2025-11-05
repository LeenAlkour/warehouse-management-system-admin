class InventoryModel {
  final int? id;
  final DateTime? requestedAt;
  final String? type;
  final String? status;
  final DateTime? completedAt;
  final String? notes;
  final String? scheduleFrequency;
  final int? scheduleInterval;

  InventoryModel({
    this.id,
    this.requestedAt,
    this.type,
    this.status,
    this.completedAt,
    this.notes,
    this.scheduleFrequency,
    this.scheduleInterval,
  });

  factory InventoryModel.fromJson(Map<String, dynamic> json) {
    return InventoryModel(
      id: json['id'],
      requestedAt: DateTime.parse(json['requested_at']),
      type: json['type'],
      status: json['status'],
      completedAt: json['completed_at'] != null
          ? DateTime.parse(json['completed_at'])
          : null,
    );
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {
      'type': type,
      'notes': notes,
    };

    if (type == 'scheduled') {
      data['schedule_frequency'] = scheduleFrequency;
      data['schedule_interval'] = scheduleInterval;
    }

    return data;
  }
}
