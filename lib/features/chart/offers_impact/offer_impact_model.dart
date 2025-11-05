class OfferImpact {
  final dynamic offerId;
  final String description;
  final DateTime startsAt;
  final DateTime endsAt;
  final double salesBefore;
  final dynamic salesDuring;
  final double salesAfter;
  final double increasePercent;

  OfferImpact({
    required this.offerId,
    required this.description,
    required this.startsAt,
    required this.endsAt,
    required this.salesBefore,
    required this.salesDuring,
    required this.salesAfter,
    required this.increasePercent,
  });

  factory OfferImpact.fromJson(Map<String, dynamic> json) {
    return OfferImpact(
      offerId: json['offer_id'] ?? 0,
      description: json['description'] ?? '',
      startsAt: DateTime.parse(json['starts_at']),
      endsAt: DateTime.parse(json['ends_at']),
      salesBefore:double.parse (json['sales_before'] ?? 0),
      salesDuring:double.parse (json['sales_during'] ?? 0),
      salesAfter:double.parse (json['sales_after'] ?? 0),
      increasePercent:double.parse (json['increase_percent'] ?? 0),
    );
  }
}