import 'dart:convert';
import 'package:admin/core/strings/url.dart';
import 'package:bloc/bloc.dart';
import 'package:http/http.dart' as http;
import 'complete_status_model.dart';
import 'complete_status_event.dart';
import 'complete_status_state.dart';

class StatusBloc extends Bloc<StatusEvent, StatusState> {
  final http.Client httpClient;

  StatusBloc({required this.httpClient}) : super(StatusInitial()) {
    on<FetchStatusEvent>((event, emit) async {
      emit(StatusLoading());
      try {
        final status = await fetchCompleteStatus();
        emit(StatusLoaded(status));
      } catch (e) {
        emit(StatusError(e.toString()));
      }
    });
  }
  Future<CompleteStatus> fetchCompleteStatus() async {
    try {
      final response = await httpClient.get(Uri.parse('${BASE_URL}warehouse-design/status'));
      print(response.statusCode == 200);
      print(response.body );

      if (response.statusCode == 200) {
        print(response.statusCode == 200);
        print(response.body );
        return CompleteStatus.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to load complete status');
      }
    } catch (e) {
      rethrow;
    }
  }
}
