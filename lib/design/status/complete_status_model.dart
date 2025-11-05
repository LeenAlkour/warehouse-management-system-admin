class CompleteStatus {
  final bool complete;

  CompleteStatus({required this.complete});

  factory CompleteStatus.fromJson(Map<String, dynamic> json) {
    return CompleteStatus(
      complete: json['complete'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'complete': complete,
    };
  }
}