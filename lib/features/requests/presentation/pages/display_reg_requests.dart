import 'dart:html' as html;

import 'package:admin/core/widgets/responsive_padding.dart';
import 'package:admin/core/widgets/responsive_sized_box.dart';
import 'package:admin/features/requests/domain/entities/customer_registration_request_entity.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart' show DateFormat;

import '../../../../core/strings/url.dart';
import '../../../../core/strings/colors.dart';
import '../../../../core/widgets/custon_elevated_button.dart';
import '../bloc/all_request_installments/all_request_reg_bloc.dart';
import '../bloc/all_request_installments/all_request_reg_event.dart';
import '../bloc/all_request_installments/all_request_reg_state.dart';
import '../bloc/all_request_reg/all_request_reg_bloc.dart';
import '../bloc/all_request_reg/all_request_reg_event.dart';
import '../bloc/all_request_reg/all_request_reg_state.dart';

class DisplayRegRequests extends StatefulWidget {
  const DisplayRegRequests({super.key});

  @override
  State<DisplayRegRequests> createState() => _DisplayRegRequestsState();
}

class _DisplayRegRequestsState extends State<DisplayRegRequests> {
  final ScrollController _registrationScrollController = ScrollController();
  final ScrollController _installmentsScrollController = ScrollController();

  @override
  void initState() {
    context.read<InstallmentsRequestBloc>().add(GetAllInstallmentsRequestRegEvent());
    context.read<RequestBloc>().add(GetAllRequestRegEvent());
    super.initState();
  }

  @override
  void dispose() {
    _registrationScrollController.dispose();
    _installmentsScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ResponsivePadding(
      percentage: 0.02,
      child: Scaffold(
        backgroundColor: backColorApp,
        body: Column(
          children: [
            // Registration Requests Section
            Expanded(
              flex: 1,
              child: BlocBuilder<RequestBloc, RequestBlocState>(
                builder: (context, state) {
                  if (state is LoadingRequestsState) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is ErrorRequestsState) {
                    return Center(child: Text(state.message));
                  } else if (state is LoadedRequestsState) {

                    return _buildRequestsTable(
                      context,
                      state.requests,
                      "طلبات الانضمام الى التطبيق",
                      _registrationScrollController,
                          (item) {
                        context.read<RequestBloc>().add(
                          UpdateStatusEvent(
                            status: 'accepted',
                            id: item.id,
                          ),
                        );
                      },
                          (item) {
                        context.read<RequestBloc>().add(
                          UpdateStatusEvent(
                            status: 'rejected',
                            id: item.id,
                          ),
                        );
                      },
                    );
                  } else {
                    return const Center(child: Text("جارٍ التحميل..."));
                  }
                },
              ),
            ),

            const SizedBox(height: 20),

            // Installments Requests Section
            Expanded(
              flex: 1,
              child: BlocBuilder<InstallmentsRequestBloc, InstallmentsRequestBlocState>(
                builder: (context, state) {
                  if (state is LoadingInstallmentsRequestsState) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is ErrorInstallmentsRequestsState) {
                    return Center(child: Text(state.message));
                  } else if (state is LoadedInstallmentsRequestsState) {
                   
                    return _buildRequestsTable(
                      context,
                      state.requests,
                      "طلبات التقسيط",
                      _installmentsScrollController,
                          (item) {
                        context.read<InstallmentsRequestBloc>().add(
                          UpdateInstallmentsStatusEvent(
                            status: 'accepted',
                            id: item.id,
                          ),
                        );
                      },
                          (item) {
                        context.read<InstallmentsRequestBloc>().add(
                          UpdateInstallmentsStatusEvent(
                            status: 'rejected',
                            id: item.id,
                          ),
                        );
                      },
                    );
                  } else {
                    return const Center(child: Text("جارٍ التحميل..."));
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRequestsTable(
      BuildContext context,
      List<CustomerRegistrationRequestEntity> requests,
      String title,
      ScrollController scrollController,
      Function(CustomerRegistrationRequestEntity) onAccept,
      Function(CustomerRegistrationRequestEntity) onReject,
      ) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              title,
              style: TextStyle(color: colorApp, fontSize: 20),
            ),
          ),
         requests.isNotEmpty? Expanded(
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  // Header
                  Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 8,
                      horizontal: 12,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF007E8D).withOpacity(0.1),
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(8),
                        topRight: Radius.circular(8),
                      ),
                    ),
                    child: const Row(
                      children: [
                        Expanded(
                          flex: 1,
                          child: Text(
                            'ID',
                            textAlign: TextAlign.center,
                          ),
                        ),
                        Expanded(
                          flex: 1,
                          child: Text(
                            'الاسم',
                            textAlign: TextAlign.center,
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(
                            'البريد الالكتروني',
                            textAlign: TextAlign.center,
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(
                            'رقم الهاتف',
                            textAlign: TextAlign.center,
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(
                            'تاريخ الارسال',
                            textAlign: TextAlign.center,
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(
                            'السجل',
                            textAlign: TextAlign.center,
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(
                            'الإجراءات',
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Items List with Scroll
                  Expanded(
                    child: ListView.builder(
                      controller: scrollController,
                      itemCount: requests.length,
                      itemBuilder: (context, index) {
                        final item = requests[index];
                        return Container(
                          margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.3),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: Text(
                                    "#${item.id}",
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(fontWeight: FontWeight.bold),
                                  ),
                                ),
                                Expanded(
                                  flex: 1,
                                  child: Text(
                                    item.name.toString(),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                                Expanded(
                                  flex: 2,
                                  child: Text(
                                    item.email,
                                    textAlign: TextAlign.center,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                Expanded(
                                  flex: 2,
                                  child: Text(
                                    item.phoneNumber,
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                                Expanded(
                                  flex: 2,
                                  child: Text(
                                    DateFormat('yyyy-MM-dd HH:mm').format(item.createdAt!),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                                Expanded(
                                  flex: 2,
                                  child: Center(
                                    child: IconButton(
                                      onPressed: () {
                                        _showCertificateDialog(context, item);
                                      },
                                      icon: const Icon(Icons.file_open_outlined),
                                      tooltip: 'عرض السجل',
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 2,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      CustomElevatedButton(
                                        onPressed: () => onAccept(item),
                                        text: 'قبول',
                                        color: Colors.green.shade300,
                                      ),
                                      const SizedBox(width: 8),
                                      CustomElevatedButton(
                                        onPressed: () => onReject(item),
                                        text: 'رفض',
                                        color: Colors.red.shade300,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ):Expanded(child: Center(child: Text("لايوجد $title"))),
        ],
      ),
    );
  }

  void _showCertificateDialog(BuildContext context, CustomerRegistrationRequestEntity item) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: "عرض السجل",
      pageBuilder: (context, anim1, anim2) {
        return Align(
          alignment: Alignment.center,
          child: Material(
            color: Colors.transparent,
            child: Container(
              height: MediaQuery.of(context).size.height * 0.70,
              width: MediaQuery.of(context).size.width * 0.70,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 10,
                    offset: Offset(2, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "سجل المستخدم: ${item.name}",
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close),
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Center(
                      child: GestureDetector(
                        onTap: () {
                          html.window.open(
                            "${BASE_URL}showCertificate/${item.id}/certificate",
                            '_certificate',
                          );
                        },
                        child: ResponsiveSizedBox(
                          heightPercent: 0.6,
                          widthPercent: 0.6,
                          child: Image.network(
                            "${BASE_URL}showCertificate/${item.id}/certificate",
                            fit: BoxFit.contain,
                            loadingBuilder: (context, child, loadingProgress) {
                              if (loadingProgress == null) return child;
                              return Center(
                                child: CircularProgressIndicator(
                                  value: loadingProgress.expectedTotalBytes != null
                                      ? loadingProgress.cumulativeBytesLoaded /
                                      loadingProgress.expectedTotalBytes!
                                      : null,
                                ),
                              );
                            },
                            errorBuilder: (context, error, stackTrace) {
                              return const Center(
                                child: Icon(Icons.error_outline, color: Colors.red, size: 50),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text(
                      "انقر على الصورة لفتحها في نافذة جديدة",
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
      transitionBuilder: (context, anim1, anim2, child) {
        return ScaleTransition(
          scale: anim1.drive(CurveTween(curve: Curves.easeOut)),
          child: child,
        );
      },
      transitionDuration: const Duration(milliseconds: 300),
    );
  }
}