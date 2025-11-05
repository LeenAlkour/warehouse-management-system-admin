class Offer {
  final int? offerId;
  final bool isValid;
  final String discountType;
  final int discountValue;
  final String? description;
  final String startsAt;
  final String endsAt;
  final List<OfferItem> offerItems;

  Offer({
    this.offerId,
    required this.isValid,
    required this.discountType,
    required this.discountValue,
    this.description,
    required this.startsAt,
    required this.endsAt,
    required this.offerItems,
  });

  // من JSON
  factory Offer.fromJson(Map<String, dynamic> json) {
    return Offer(
      offerId: json['offer_id'],
      isValid: json["is_valid"] == 1 ? true : false,
      discountType: json['discount_type'] == "fixed_price"
          ? "سعر ثابت"
          : "نسبة",
      discountValue: json['discount_value'],
      description: json['description'],
      startsAt: json['starts_at'],
      endsAt: json['ends_at'],
      offerItems: (json['offer_items'] as List)
          .map((item) => OfferItem.fromJson(item))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (offerId != null) 'offerId': offerId,
      "is_valid": isValid ? 1 : 0,
      'discount_type': discountType,
      'discount_value':discountValue,
      'description': description,
      'starts_at': startsAt,
      'ends_at': endsAt,
      'offer_items': offerItems.map((item) => item.toJson()).toList(),
    };
  }

  // إنشاء نسخة معدلة (للتحديث)
  Offer copyWith({
    int? offerId,
    bool? isValid,
    String? discountType,
    int? discountValue,
    String? description,
    String? startsAt,
    String? endsAt,
    List<OfferItem>? offerItems,
  }) {
    return Offer(
      offerId: offerId ?? this.offerId,
      isValid: isValid ?? this.isValid,
      discountType: discountType ?? this.discountType,
      discountValue: discountValue ?? this.discountValue,
      description: description ?? this.description,
      startsAt: startsAt ?? this.startsAt,
      endsAt: endsAt ?? this.endsAt,
      offerItems: offerItems ?? this.offerItems,
    );
  }

  // إنشاء من NewOffer (إذا كنت تستخدم NewOffer سابقاً)
  factory Offer.fromNewOffer({
    required String discountType,
    required int discountValue,
    required bool isValid,
    required String description,
    required String startsAt,
    required String endsAt,
    required List<OfferItem> offerItems,
  }) {
    return Offer(
      discountType: discountType,
      discountValue: discountValue,
      isValid: isValid,
      description: description,
      startsAt: startsAt,
      endsAt: endsAt,
      offerItems: offerItems,
    );
  }
}

class OfferItem {
  final int? offerItemId; // اختياري للعناصر الجديدة
  final int? originalItemId; // قد يكون اختيارياً
  final String requiredQuantity;
  final int itemId;
  final String item;
  final dynamic itemUnitId;

  OfferItem({
    this.offerItemId,
    this.originalItemId,
    required this.requiredQuantity,
    required this.itemId,
    required this.item,
    required this.itemUnitId,
  });

  factory OfferItem.fromJson(Map<String, dynamic> json) {
    return OfferItem(
      offerItemId: json['offer_item_id'],
      originalItemId: json['original_item_id'],
      requiredQuantity: json['required_quantity'],
      itemId: json['item_id'],
      item: json['item'],
      itemUnitId: json['item_unit_id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (offerItemId != null) 'offer_item_id': offerItemId,
      if (originalItemId != null) 'original_item_id': originalItemId,
      'required_quantity': double.parse(requiredQuantity),
      'item_id': itemId,
      'item_unit_id': itemUnitId,
    };
  }

  OfferItem copyWith({
    int? offerItemId,
    int? originalItemId,
    String? requiredQuantity,
    int? itemId,
    String? item,
    dynamic itemUnitId,
  }) {
    return OfferItem(
      offerItemId: offerItemId ?? this.offerItemId,
      originalItemId: originalItemId ?? this.originalItemId,
      requiredQuantity: requiredQuantity ?? this.requiredQuantity,
      itemId: itemId ?? this.itemId,
      item: item ?? this.item,
      itemUnitId: itemUnitId ?? this.itemUnitId,
    );
  }
}
