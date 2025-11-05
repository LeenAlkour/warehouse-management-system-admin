import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'dart:html' as html;

import 'download_invoice_bloc.dart';
import 'download_invoice_event.dart';
import 'download_invoice_state.dart'; // لحفظ الملف في الويب

class DownloadReportButton extends StatelessWidget {
  final int orderId;

  const DownloadReportButton({
    super.key,
    required this.orderId,
  });

  @override
  Widget build(BuildContext context) {
    return BlocListener<DownloadFileReportBloc, DownloadFileReportState>(
      listener: (context, state) {
        if (state is DownloadFileReportSuccess) {


          // إظهار رسالة نجاح
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('تم تنزيل التقرير بنجاح')),
          );
        } else if (state is DownloadFileReportFailure) {
          // إظهار رسالة خطأ
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.error)),
          );
        }
      },
      child: BlocBuilder<DownloadFileReportBloc, DownloadFileReportState>(
        builder: (context, state) {
          return IconButton(

            icon: Icon(Icons.download),
            onPressed: state is DownloadFileReportLoading
                ? null
                : () {
              context.read<DownloadFileReportBloc>().add(
                DownloadFileReportRequested(
                  orderId: orderId,
                ),
              );
            },
          );
        },
      ),
    );
  }
}