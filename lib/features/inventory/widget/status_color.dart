import 'dart:ui';

import 'package:flutter/material.dart';

Color getInventoryStatusColor(String status) {
  switch (status.toLowerCase()) {
    case 'completed':
      return Colors.green;
    case 'in_progress':
      return Colors.blue;
    case 'pending':
      return Colors.orange;
    case 'cancelled':
      return Colors.red;
    default:
      return Colors.grey;
  }
}
String  getInventoryStatusName(String status) {
  switch (status.toLowerCase()) {
    case 'completed':
      return 'مكتمل';
    case 'in_progress':
      return "قيد التنفيذ";
    case 'pending':
      return 'انتظار التنفيذ';
    case 'cancelled':
      return "تم الالغاء";
    default:
      return "";
  }
}
String getFrequencyText(String frequency) {
  switch (frequency) {
    case 'days':
      return 'يومي';
    case 'weeks':
      return 'أسبوعي';
    case 'months':
      return 'شهري';
    case 'years':
      return 'سنوي';
    default:
      return frequency;
  }
}
String getIntervalText(int interval, String frequency) {
  switch (frequency) {
    case 'days':
      return interval > 1 ? 'أيام' : 'يوم';
    case 'weeks':
      return interval > 1 ? 'أسابيع' : 'أسبوع';
    case 'months':
      return interval > 1 ? 'شهور' : 'شهر';
    case 'years':
      return interval > 1 ? 'سنوات' : 'سنة';
    default:
      return frequency;
  }
}
Text getDiscrepancyText(double discrepancy) {
 if(discrepancy<0){
   return Text("$discrepancy  نقص   ",style: TextStyle(color: Colors.red,fontWeight: FontWeight.bold),);
 }
 else if(discrepancy>0){
   return Text("$discrepancy  زيادة   ",style: TextStyle(color: Colors.green,fontWeight: FontWeight.bold  ));
 }
 else return Text("$discrepancy  مطابق   ",style: TextStyle(color: Colors.grey,fontWeight: FontWeight.bold ),);
}