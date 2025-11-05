

import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

import '../../../../core/strings/url.dart';
import '../model/validity_model.dart';
import 'expired_soon_event.dart';
import 'expired_soon_state.dart';

class ExpiredSoonBloc extends Bloc<ExpiredSoonEvent, ExpiredSoonState> {
  final http.Client httpClient;

  ExpiredSoonBloc({required this.httpClient}) : super(ExpiredSoonStateInitial()) {
    on<FetchExpiredSoonEvent>((event, emit) async {
      emit(ExpiredSoonStateLoading());
      try {
        final expired = await getExpired(event.targetDate);
        emit(ExpiredSoonStateLoaded(expiredSoon: expired));
      } catch (e) {

        emit(ExpiredSoonStateError(message: e.toString()));
        rethrow;
      }
    });
  }
  Future getExpired(int? targetDate ) async {
    try {
      final response = await httpClient.get(
          Uri.parse('${BASE_URL}items/expiring-soon?days=$targetDate'),headers: header
      );
      print(response.statusCode);
      print("${response.statusCode}------------------------------getSoonExpired");

      if (response.statusCode == 200) {
        print(response.statusCode);
        print(response.body);

        final data =  json.decode(response.body);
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
