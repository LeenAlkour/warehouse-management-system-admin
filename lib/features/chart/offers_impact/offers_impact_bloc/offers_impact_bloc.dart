import 'dart:async';
import 'dart:convert';
import 'package:admin/core/strings/url.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:http/http.dart' as http;

import '../offer_impact_model.dart';
import 'offers_impact_event.dart';
import 'offers_impact_state.dart';


class OffersImpactBloc extends Bloc<OffersImpactEvent, OffersImpactState> {

  OffersImpactBloc() : super(OffersImpactInitial()) {
    on<LoadOffersImpactEvent>(_onLoadOffersImpact);
    on<RefreshOffersImpactEvent>(_onRefreshOffersImpact);
  }

  Future<void> _onLoadOffersImpact(
      LoadOffersImpactEvent event,
      Emitter<OffersImpactState> emit,
      ) async {
    emit(OffersImpactLoading());
    try {
      final offers = await getOffersImpactWithIncrease();
      emit(OffersImpactLoaded(offers: offers));
    } catch (e) {
      emit(OffersImpactError(message: 'Failed to load offers impact: $e'));
    }
  }

  Future<void> _onRefreshOffersImpact(
      RefreshOffersImpactEvent event,
      Emitter<OffersImpactState> emit,
      ) async {
    try {
      final offers = await getOffersImpactWithIncrease();
      emit(OffersImpactLoaded(offers: offers));
    } catch (e) {
      emit(OffersImpactError(message: 'Failed to refresh offers impact: $e'));
    }
  }
  Future<List<OfferImpact>> getOffersImpactWithIncrease() async {
    try {
      final response = await http.get(
          Uri.parse('${BASE_URL}reports/getOffersImpactWithIncrease'),
          headers: header
      );

      print("${response.statusCode}====++++++++++++++++++");
      print("${response.body}====++++++++++++++++++");
      if (response.statusCode == 200) { // يجب أن يكون 200 وليس 500 للنجاح
        final Map<String, dynamic> data = json.decode(response.body);

        if (data['success'] == true) {
          final List<dynamic> offersData = data['data']; // استخدام البيانات الفعلية من الresponse

          return offersData.map((json) => OfferImpact.fromJson(json)).toList();
        } else {
          throw Exception('API returned success: false');
        }
      } else {
        // في حالة فشل الAPI، يمكنك إرجاع البيانات التجريبية
        final List<dynamic> offersData = [

        ];
        return offersData.map((json) => OfferImpact.fromJson(json)).toList();
      }
    } catch (e) {
      throw Exception('Error fetching offers impact: $e');
    }
  }}