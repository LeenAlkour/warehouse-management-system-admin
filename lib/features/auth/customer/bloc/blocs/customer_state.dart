
import '../../../../../imports.dart';
import '../../customer_model.dart';

abstract class ReportState extends Equatable {
  const ReportState();

  @override
  List<Object> get props => [];
}

class ReportInitial extends ReportState {}

class ReportLoading extends ReportState {}

class ReportLoaded extends ReportState {
  final List<ReportCustomer> reportCustomers;

  const ReportLoaded({required this.reportCustomers});

  @override
  List<Object> get props => [reportCustomers];
}

class ReportCustomerSelected extends ReportState {
  final List<ReportCustomer> reportCustomers;
  final ReportCustomer? selectedReportCustomer;

  const ReportCustomerSelected({
    required this.reportCustomers,
    this.selectedReportCustomer,
  });

  @override
  List<Object> get props => [reportCustomers, selectedReportCustomer ?? ReportCustomer(
      id: 0,
      userId: 0,
      commercialCertificate: '',
      points: 0,
      phoneNumber: '',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      user: User(
          id: 0,
          name: '',
          email: '',
          userType: '',
          isActive: 0
      )
  )];
}

class ReportFiltered extends ReportState {
  final List<ReportCustomer> reportCustomers;
  final List<ReportCustomer> originalCustomers;

  const ReportFiltered({
    required this.reportCustomers,
    required this.originalCustomers,
  });

  @override
  List<Object> get props => [reportCustomers, originalCustomers];
}

class ReportError extends ReportState {
  final String message;

  const ReportError(this.message);

  @override
  List<Object> get props => [message];
}