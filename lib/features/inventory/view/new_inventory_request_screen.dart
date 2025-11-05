import 'package:admin/core/strings/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:admin/features/inventory/bloc/list_reports_bloc/inventory_report_event.dart';
import 'package:admin/features/inventory/bloc/list_reports_bloc/inventory_report_bloc.dart';
import 'package:admin/features/inventory/bloc/list_reports_bloc/inventory_report_state.dart';
import 'package:admin/features/inventory/model/inventory_report_model.dart';

void showNewInventoryRequestDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return Directionality(
        textDirection: TextDirection.rtl,
        child: Dialog(
          insetPadding: EdgeInsets.all(20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          elevation: 10,
          child: NewInventoryRequestDialogContent(),
        ),
      );
    },
  );
}

class NewInventoryRequestDialogContent extends StatefulWidget {
  @override
  _NewInventoryRequestDialogContentState createState() =>
      _NewInventoryRequestDialogContentState();
}

class _NewInventoryRequestDialogContentState
    extends State<NewInventoryRequestDialogContent> {
  final _formKey = GlobalKey<FormState>();
  String _type = 'immediate';
  String _notes = '';
  String? _frequency;
  int? _interval;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(maxWidth: 500),
      padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'طلب جرد جديد',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: colorApp,
                ),
              ),
              IconButton(
                icon: Icon(Icons.close, color: Colors.grey),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
          Divider(height: 30, thickness: 1),
          Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTypeDropdown(),
                  SizedBox(height: 20),
                  _buildNotesField(),
                  if (_type == 'scheduled') ...[
                    SizedBox(height: 20),
                    _buildFrequencyDropdown(),
                    SizedBox(height: 20),
                    _buildIntervalField(),
                  ],
                  SizedBox(height: 30),
                  _buildActionButtons(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTypeDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'نوع الجرد',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.grey[700],
          ),
        ),
        SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey[300]!),
            borderRadius: BorderRadius.circular(8),
            color: Colors.grey[50],
          ),
          child: DropdownButtonFormField<String>(
            value: _type,
            isExpanded: true,
            decoration: InputDecoration(
              fillColor: Colors.transparent,
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 14,
              ),
              filled: true,
            ),
            items: [
              DropdownMenuItem(
                value: 'immediate',
                child: Text('جرد فوري', style: TextStyle(fontSize: 16)),
              ),
              DropdownMenuItem(
                value: 'scheduled',
                child: Text('جرد مجدول', style: TextStyle(fontSize: 16)),
              ),
            ],
            onChanged: (value) {
              setState(() {
                _type = value!;
              });
            },
          ),
        ),
      ],
    );
  }

  Widget _buildNotesField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'ملاحظات',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.grey[700],
          ),
        ),
        SizedBox(height: 8),
        TextFormField(
          decoration: InputDecoration(
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            filled: true,
            fillColor: Colors.grey[50],
            hintText: 'أدخل ملاحظاتك هنا...',
            hintStyle: TextStyle(color: Colors.grey[500]),
          ),
          maxLines: 3,

          onSaved: (value) => _notes = value!,
        ),
      ],
    );
  }

  Widget _buildFrequencyDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'التكرار',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.grey[700],
          ),
        ),
        SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.grey[50],
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey[300]!),
          ),

          child: DropdownButtonFormField<String>(
            value: _frequency,
            isExpanded: true,
            decoration: InputDecoration(
              fillColor: Colors.transparent,
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 14,
              ),
              filled: true,

            ),
            validator: (value) {
              if (_type == 'scheduled' && value == null) {
                return 'هذا الحقل مطلوب';
              }
              return null;
            },
            items: [
              DropdownMenuItem(
                value: 'days',
                child: Text('يومي', style: TextStyle(fontSize: 16)),
              ),
              DropdownMenuItem(
                value: 'weeks',
                child: Text('أسبوعي', style: TextStyle(fontSize: 16)),
              ),
              DropdownMenuItem(
                value: 'months',
                child: Text('شهري', style: TextStyle(fontSize: 16)),
              ),DropdownMenuItem(
                value: 'years',
                child: Text('سنوي', style: TextStyle(fontSize: 16)),
              ),
            ],
            onChanged: (value) {
              setState(() {
                _frequency = value;
              });
            },
            onSaved: (value) => _frequency = value,
          ),
        ),
      ],
    );
  }

  Widget _buildIntervalField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'معدل التكرار',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.grey[700],
          ),
        ),
        SizedBox(height: 8),
        TextFormField(
          inputFormatters:
               <TextInputFormatter>[FilteringTextInputFormatter.digitsOnly]
    ,
          decoration: InputDecoration(
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            filled: true,
            fillColor: Colors.grey[50],
            hintText: 'مثال: لمدة 7 ايام ',
          ),
          keyboardType: TextInputType.number,
          validator: (value) {
            if (_type == 'scheduled' && (value == null || value.isEmpty)) {
              return 'هذا الحقل مطلوب';
            }
            return null;
          },
          onSaved: (value) => _interval = int.parse(value!),
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    return BlocConsumer<InventoryReportBloc, InventoryReportState>(
      listener: (context, state) {
        if (state is RequestSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('تم إرسال الطلب بنجاح'),
              backgroundColor: Colors.green,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          );
          Navigator.of(context).pop();
        }
      },
      builder: (context, state) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            TextButton(
              style: TextButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text(
                'إلغاء',
                style: TextStyle(fontSize: 16, color: Colors.grey[700]),
              ),
            ),
            SizedBox(width: 10),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF007E8D),
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                elevation: 2,
              ),
              onPressed: state is LoadingInventoryReportState
                  ? null
                  : () {
                      if (_formKey.currentState!.validate()) {
                        _formKey.currentState!.save();
                        final request = InventoryModel(
                          type: _type,
                          notes: _notes,
                          scheduleFrequency: _frequency,
                          scheduleInterval: _interval,
                        );
                        context.read<InventoryReportBloc>().add(
                          RequestInventoryReportEvent(request),
                        );
                      }
                    },
              child: state is LoadingInventoryReportState
                  ? SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                  : Text(
                      'إرسال الطلب',
                      style: TextStyle(
                        fontSize: 16,
                      ),
                    ),
            ),
          ],
        );
      },
    );
  }
}
