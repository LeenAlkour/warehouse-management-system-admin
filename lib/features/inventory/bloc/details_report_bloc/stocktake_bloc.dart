import 'dart:convert';

import 'package:admin/core/strings/url.dart';
import 'package:admin/features/inventory/model/stocktake_model.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:http/http.dart' as http;

part 'stocktake_event.dart';
part 'stocktake_state.dart';

class StocktakeBloc extends Bloc<StocktakeEvent, StocktakeState> {
  final http.Client httpClient;

  StocktakeBloc({required this.httpClient}) : super(StocktakeInitial()) {
    on<FetchStocktake>((event, emit) async {
      emit(StocktakeLoading());
      try {
        final stocktake = await getStocktake(event.id);
        emit(StocktakeLoaded(stocktake: stocktake));
      } catch (e) {
        emit(StocktakeError(message: e.toString()));
      }
    });
  }
  Future getStocktake(int id) async {
    try {
      final response = await httpClient.get(
        Uri.parse('${BASE_URL}inventory/reports/$id'),headers: header
      );
        print(response.statusCode);
      print("${response.statusCode}------------------------------getInventoryReportDeti");

      if (response.statusCode == 200) {
        print(response.statusCode);
        print(response.body);
      //
        final data = json.decode(response.body);
       return Stocktake.fromJson(data['data']) ;

      }
    } catch (e) {
      throw e;

      print(e);
      throw Exception('Failed to load stocktake');


    }
  }


}
