import 'dart:convert';

import 'package:admin/features/item/presentation/bloc/base_unit/unit_event.dart';
import 'package:admin/features/item/presentation/bloc/base_unit/unit_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

import '../../../../../core/strings/url.dart';
import '../../../data/models/unit_model.dart';


class UnitBaseBloc extends Bloc<UnitEvent, UnitState> {
  UnitBaseBloc() : super(UnitInitial()) {
    on<FetchUnits>((event, emit) async {
      emit(UnitLoading());
      try {
        final response = await http.get(Uri.parse('${BASE_URL}showUnits'),headers: header);
        if (response.statusCode == 200) {
          final List data = json.decode(response.body);
          final units = data.map((e) => UnitModel.fromJson(e)).toList();
          emit(UnitLoaded(units));


          emit(UnitLoaded(units));
        } else {
          emit(UnitError('حدث خطأ أثناء تحميل البيانات'));
        }
      } catch (e) {
        emit(UnitError('فشل الاتصال بالسيرفر'));
      }
    });
    on<AddUnit>((event, emit) async {
      emit(UnitLoading());
      try {
        print("==========");

        final response = await http.post(
          Uri.parse('${BASE_URL}addUnit'),
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
          body: jsonEncode({
            'name': event.name,
            'type': event.type,
          }),
        );

        print(response.statusCode);
        print(response.body);
        if (response.statusCode == 200 || response.statusCode == 201) {
          print(response.statusCode);
          print(response.body);
          // إعادة تحميل القائمة
          add(FetchUnits());
        } else {
          emit(UnitError('فشل في إضافة الوحدة'));
        }
      } catch (e) {
        emit(UnitError('فشل الاتصال بالسيرفر'));
      }
    });

  }
}
