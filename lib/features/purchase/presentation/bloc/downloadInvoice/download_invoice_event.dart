
import 'package:equatable/equatable.dart';

abstract class DownloadFileReportEvent extends Equatable {
  const DownloadFileReportEvent();

  @override
  List<Object> get props => [];
}

class DownloadFileReportRequested extends DownloadFileReportEvent {
  final int orderId;

  const DownloadFileReportRequested({required this.orderId,});

  @override
  List<Object> get props => [orderId, ];
}