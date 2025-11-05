class Invoice {
  final InvoiceHeader header;
  final SupplierDetails supplier;
  final OrderDetails order;
  final List<InvoiceItem> items;
  final InvoiceSummary summary;
  final InvoiceNotes notes;

  Invoice({
    required this.header,
    required this.supplier,
    required this.order,
    required this.items,
    required this.summary,
    required this.notes,
  });

  factory Invoice.fromJson(Map<String, dynamic> json) {
    return Invoice(
      header: InvoiceHeader.fromJson(json['invoice_header']),
      supplier: SupplierDetails.fromJson(json['supplier_details']),
      order: OrderDetails.fromJson(json['order_details']),
      items: List<InvoiceItem>.from(
          json['items_table'].map((x) => InvoiceItem.fromJson(x))),
      summary: InvoiceSummary.fromJson(json['summary']),
      notes: InvoiceNotes.fromJson(json['notes']),
    );
  }
}

class InvoiceHeader {
  final String title;
  final String invoiceNumber;
  final String issueDate;
  final String dueDate;

  InvoiceHeader({
    required this.title,
    required this.invoiceNumber,
    required this.issueDate,
    required this.dueDate,
  });

  factory InvoiceHeader.fromJson(Map<String, dynamic> json) {
    return InvoiceHeader(
      title: json['title'] ?? '',
      invoiceNumber: json['invoice_number'] ?? '',
      issueDate: json['issue_date'] ?? '',
      dueDate: json['due_date'] ?? '',
    );
  }
}

class SupplierDetails {
  final String billedFrom;
  final String name;
  final String address;
  final String phone;
  final String email;

  SupplierDetails({
    required this.billedFrom,
    required this.name,
    required this.address,
    required this.phone,
    required this.email,
  });

  factory SupplierDetails.fromJson(Map<String, dynamic> json) {
    return SupplierDetails(
      billedFrom: json['billed_from'] ?? '',
      name: json['name'] ?? '',
      address: json['address'] ?? '',
      phone: json['phone'] ?? '',
      email: json['email'] ?? '',
    );
  }
}

class OrderDetails {
  final String invoiceDetails;
  final String invoiceNoLabel;
  final String issueDateLabel;
  final String dueDateLabel;
  final String statusLabel;
  final String status;

  OrderDetails({
    required this.invoiceDetails,
    required this.invoiceNoLabel,
    required this.issueDateLabel,
    required this.dueDateLabel,
    required this.statusLabel,
    required this.status,
  });

  factory OrderDetails.fromJson(Map<String, dynamic> json) {
    return OrderDetails(
      invoiceDetails: json['invoice_details'] ?? '',
      invoiceNoLabel: json['invoice_no_label'] ?? '',
      issueDateLabel: json['issue_date_label'] ?? '',
      dueDateLabel: json['due_date_label'] ?? '',
      statusLabel: json['status_label'] ?? '',
      status: json['status'] ?? '',
    );
  }
}

class InvoiceItem {
  final int number;
  final String itemCode;
  final String itemName;
  final int quantity;
  final String unitName;
  final double unitPrice;
  final double totalPrice;
  final double unitWeight;
  final double totalWeight;

  InvoiceItem({
    required this.number,
    required this.itemCode,
    required this.itemName,
    required this.quantity,
    required this.unitName,
    required this.unitPrice,
    required this.totalPrice,
    required this.unitWeight,
    required this.totalWeight,
  });

  factory InvoiceItem.fromJson(Map<String, dynamic> json) {
    return InvoiceItem(
      number: json['number'] ?? 0,
      itemCode: json['item_code'] ?? '',
      itemName: json['item_name'] ?? '',
      quantity: json['quantity'] ?? 0,
      unitName: json['unit_name'] ?? '',
      unitPrice: (json['unit_price'] ?? 0).toDouble(),
      totalPrice: (json['total_price'] ?? 0).toDouble(),
      unitWeight: (json['unit_weight'] ?? 0).toDouble(),
      totalWeight: (json['total_weight'] ?? 0).toDouble(),
    );
  }
}

class InvoiceSummary {
  final int totalItemsCount;
  final double grandTotal;

  InvoiceSummary({
    required this.totalItemsCount,
    required this.grandTotal,
  });

  factory InvoiceSummary.fromJson(Map<String, dynamic> json) {
    return InvoiceSummary(
      totalItemsCount: json['total_items_count'] ?? 0,
      grandTotal: (json['grand_total'] ?? 0).toDouble(),
    );
  }
}

class InvoiceNotes {
  final String notesLabel;
  final String content;

  InvoiceNotes({
    required this.notesLabel,
    required this.content,
  });

  factory InvoiceNotes.fromJson(Map<String, dynamic> json) {
    return InvoiceNotes(
      notesLabel: json['notes_label'] ?? '',
      content: json['content'] ?? '',
    );
  }
}