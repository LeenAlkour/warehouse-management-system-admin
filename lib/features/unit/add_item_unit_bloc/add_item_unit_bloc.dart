import 'dart:convert';
import 'package:bloc/bloc.dart';
import 'package:http/http.dart' as http;
import '../../../core/strings/url.dart';
import '../model/unit_item_model.dart';
import 'add_item_unit_event.dart';
import 'add_item_unit_state.dart';

class AddUnitBloc extends Bloc<AddItemUnitEvent, AddItemUnitState> {
  final http.Client httpClient;

  AddUnitBloc({required this.httpClient}) : super(AddUnitInitial()) {
    on<SubmitAddUnitEvent>(_onSubmitAddUnit);
  }

  Future<void> _onSubmitAddUnit(
    SubmitAddUnitEvent event,
    Emitter<AddItemUnitState> emit,
  ) async {
    emit(AddUnitLoading());

    try {
      await addUnit(event.addUnitRequest);
    } catch (e) {
      emit(AddUnitError(e.toString()));
    }
  }

  Future addUnit(ItemUnit itemUnit) async {
    try {
      print( itemUnit.toJson());
      final response = await httpClient.post(
        Uri.parse('${BASE_URL}addItemUnit'),
        body: itemUnit.toJson(),headers: header
      );
      print("${response.statusCode}------------------------------addItemUnit");

      if (response.statusCode == 200) {
        emit(AddUnitSuccess("تم اضافة الوحدة بنجاح"));
      } else {
        throw Exception('Failed to add unit: ${response.statusCode}');
      }
    } catch (e) {
      print(e);
      throw e;
    }
  }


}
