

import 'dart:typed_data';

import 'package:equatable/equatable.dart';

abstract class DownloadFileReportState extends Equatable {
  const DownloadFileReportState();

  @override
  List<Object> get props => [];
}

class DownloadFileReportInitial extends DownloadFileReportState {}

class DownloadFileReportLoading extends DownloadFileReportState {}

class DownloadFileReportSuccess extends DownloadFileReportState {
  final String message;

  const DownloadFileReportSuccess({required this.message});

  @override
  List<Object> get props => [];
}

class DownloadFileReportFailure extends DownloadFileReportState {
  final String error;

  const DownloadFileReportFailure({required this.error});

  @override
  List<Object> get props => [error];
}