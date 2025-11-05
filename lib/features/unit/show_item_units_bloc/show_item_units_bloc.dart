import 'dart:convert';

import 'package:admin/core/strings/url.dart';
import 'package:admin/features/unit/model/unit_item_model.dart';
import 'package:admin/features/unit/show_item_units_bloc/show_item_units_event.dart';
import 'package:admin/features/unit/show_item_units_bloc/show_item_units_state.dart';
import 'package:bloc/bloc.dart';
import 'package:http/http.dart' as http;


class UnitsBloc extends Bloc<UnitsEvent, UnitsState> {
  final http.Client httpClient;

  UnitsBloc({  required this.httpClient}) : super(UnitsInitial()) {
    on<LoadUnitsEvent>(_onLoadUnits);
    on<AddUnitEvent>(_onAddUnit);
    on<DeleteUnitEvent>(_onDeleteUnit);
    on<RefreshUnitsEvent>(_onRefreshUnits);
  }

  Future<void> _onLoadUnits(
    LoadUnitsEvent event,
    Emitter<UnitsState> emit,
  ) async {
    emit(UnitsLoading());
    try {
      print(event.itemId);
      if (event.itemId == null) {
        emit(UnitsError('معرف المنتج غير صالح'));
        return;
      }
      final response = await getItemUnits(event.itemId);

      emit(UnitsLoaded(response.data));
    } catch (e) {throw e;
    }
  }

  Future<void> _onAddUnit(AddUnitEvent event, Emitter<UnitsState> emit) async {
    try {
      final newUnit = await addItemUnit(event.itemUnit);
      emit(UnitAdded(newUnit));

    } catch (e) {
      emit(UnitsError(e.toString()));
    }
  }

  Future<void> _onDeleteUnit(
    DeleteUnitEvent event,
    Emitter<UnitsState> emit,
  ) async {
    try {
      await deleteItemUnit(event.itemId, event.unitId);
      emit(UnitDeleted(event.unitId));

      // Update the units list
      if (state is UnitsLoaded) {
        final currentState = state as UnitsLoaded;
        final updatedUnits = currentState.itemUnits
            .where((unit) => unit.id != event.unitId)
            .toList();
        emit(UnitsLoaded(updatedUnits));
      }
    } catch (e) {
      emit(UnitsError(e.toString()));
    }
  }

  Future<void> _onRefreshUnits(
    RefreshUnitsEvent event,
    Emitter<UnitsState> emit,
  ) async {
    emit(UnitsLoading());
    try {
      final response = await getItemUnits(event.itemId);
      emit(UnitsLoaded(response.data));
    } catch (e) {
      throw e;
      // emit(UnitsError(e.toString()));
    }
  }

  Future<UnitsResponse> getItemUnits(int itemId) async {
    try {
      final response = await httpClient.get(
        Uri.parse('${BASE_URL}showAllItemUnit/$itemId'),
        headers: header,
      );
      print("${response.statusCode}------------------------------showAllItemUnit");

      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        return UnitsResponse.fromJson(jsonResponse);
      } else {
        throw Exception('Failed to load units: ${response.statusCode}');
      }
    } catch (e) { throw e;

    }
  }

  Future<ItemUnit> addItemUnit(ItemUnit itemUnit) async {
    try {
      final response = await httpClient.post(
        Uri.parse('${BASE_URL}addItemUnit'),
        headers: header,
        body: json.encode(itemUnit.toJson()),
      );
      print("${response.statusCode}------------------------------addItemUnit");

      if (response.statusCode == 201) {
        final jsonResponse = json.decode(response.body);
        return ItemUnit.fromJson(jsonResponse['data']);
      } else {
        throw Exception('Failed to add unit: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to add unit: $e');
    }
  }

  Future<void> deleteItemUnit(int itemId, int unitId) async {
    try {
      final response = await httpClient.delete(
        Uri.parse('${BASE_URL}items/$itemId/units/$unitId'),
        headers: header,

      );
      print("${response.statusCode}------------------------------deleteItemUnit");

      if (response.statusCode != 200 && response.statusCode != 204) {
        throw Exception('Failed to delete unit: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to delete unit: $e');
    }
  }
}
