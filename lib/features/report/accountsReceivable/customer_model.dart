class CustomerResponse {
  final bool success;
  final List<Customer> data;

  CustomerResponse({required this.success, required this.data});

  factory CustomerResponse.fromJson(Map<String, dynamic> json) {
    return CustomerResponse(
      success: json['success'],
      data: (json['data'] as List)
          .map((customer) => Customer.fromJson(customer))
          .toList(),
    );
  }
}

class Customer {
  final int customerId;
  final String customerName;
  final String remainingBalance;
  final String totalInstallmentsPaid;

  Customer({
    required this.customerId,
    required this.customerName,
    required this.remainingBalance,
    required this.totalInstallmentsPaid,
  });

  factory Customer.fromJson(Map<String, dynamic> json) {
    return Customer(
      customerId: json['customer_id'],
      customerName: json['customer_name'],
      remainingBalance: json['remaining_balance'],
      totalInstallmentsPaid: json['total_installments_paid'],
    );
  }
}