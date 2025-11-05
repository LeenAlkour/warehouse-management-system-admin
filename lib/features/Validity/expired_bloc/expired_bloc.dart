import 'dart:convert';

import 'package:admin/core/strings/url.dart';
import 'package:admin/features/inventory/model/stocktake_model.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:http/http.dart' as http;

import '../model/validity_model.dart';
import 'expired_event.dart';
import 'expired_state.dart';

class ExpiredBloc extends Bloc<ExpiredEvent, ExpiredState> {
  final http.Client httpClient;

  ExpiredBloc({required this.httpClient}) : super(ExpiredStateInitial()) {
    on<FetchExpiredEvent>((event, emit) async {
      emit(ExpiredStateLoading());
      try {
        final expired = await getExpired();
        emit(ExpiredStateLoaded(expired: expired));
      } catch (e) {
        emit(ExpiredStateError(message: e.toString()));
        rethrow;

      }
    });
  }
  Future getExpired() async {
    try {
      final response = await httpClient.get(
          Uri.parse('${BASE_URL}items/expired'),headers: header
      );
      print(response.statusCode);
      print("${response.statusCode}------------------------------getExpired");

      if (response.statusCode == 200) {
        print(response.statusCode);
        print(response.body);

        final data = json.decode(response.body);
        return (data['data'] as List)
            .map((order) => ValidityModel.fromJson(order))
            .toList();
      }
    } catch (e) {

      print(e);
      throw Exception('Failed to load stocktake');

    }
  }


}
