import 'dart:convert';
import 'package:bloc/bloc.dart';
import 'package:http/http.dart' as http;
import 'package:meta/meta.dart';

import '../../../core/strings/url.dart';
import '../../chart/chart_main_screen.dart';
import '../model/offer_model.dart';
import 'offers_event.dart';
import 'offers_state.dart';


class OffersBloc extends Bloc<OffersEvent, OffersState> {
  final http.Client httpClient;

  String _searchQuery = '';
  String _filterStatus = 'all';

  OffersBloc({ required this.httpClient}) : super(OffersInitial()) {
    on<LoadOffersEvent>(_onLoadOffers);
    on<AddOfferEvent>(_onAddOffer);
    on<UpdateOfferEvent>(_onUpdateOffer);
    on<DeleteOfferEvent>(_onDeleteOffer);
    on<SearchOffersEvent>(_onSearchOffers);
    on<FilterOffersEvent>(_onFilterOffers);
  }

  Future<void> _onLoadOffers(
      LoadOffersEvent event,
      Emitter<OffersState> emit,
      ) async {
    emit(OffersLoading());

    try {
      final response = await httpClient.get(
        Uri.parse('${BASE_URL}${event.type}'),
        headers: header,
      );

      if (response.statusCode == 200) {
        print("${response.statusCode}------------------------------showAllOffers");

        final List<dynamic> data = json.decode(response.body)['data'];
        final List<Offer> offers = data.map((json) => Offer.fromJson(json)).toList();

        final filteredOffers = _applyFilters(offers, _searchQuery, _filterStatus);

        if (filteredOffers.isEmpty) {
          emit(OffersEmpty());
        } else {
          emit(OffersLoaded(offers, filteredOffers));
        }
      } else {
        emit(OffersError('فشل في تحميل العروض: ${response.statusCode}'));
      }
    } catch (e) {
      throw e;
      emit(OffersError('خطأ في الاتصال: $e'));
    }
  }

  Future<void> _onAddOffer(
      AddOfferEvent event,
      Emitter<OffersState> emit,
      ) async {
    try {
      print(json.encode(event.offer.toJson()),);

      final response = await httpClient.post(
        Uri.parse('${BASE_URL}addSpecialOrder'),
        headers: header,
        body: json.encode(event.offer.toJson()),
      );
      print("${response.statusCode}------------------------------addSpecialOrder");

      if (response.statusCode == 201) {
        print("${response.statusCode}addSpecialOrder");


        add(LoadOffersEvent(type: "showAllOffers"));
      } else {
        emit(OffersError('فشل في إضافة العرض: ${response.statusCode}'));
      }
    } catch (e) {
      throw e;

      emit(OffersError('خطأ في الاتصال: $e'));
    }
  }

  Future<void> _onUpdateOffer(
      UpdateOfferEvent event,
      Emitter<OffersState> emit,
      ) async {
    try {

      final response = await httpClient.put(
        Uri.parse('${BASE_URL}updateOfferStatus'),

        headers:header,
        body: json.encode({
          'status':event.status?1:0,
          'offerId':event.offerId

        }),
      );
      print("${response.statusCode}updateOfferStatus");
      print("${response.statusCode}------------------------------updateOfferStatus");

      if (response.statusCode == 200) {
        print("${response.statusCode}updateOfferStatus");


        add(LoadOffersEvent(type: "showAllOffers"));
      } else {
        emit(OffersError('فشل في تحديث العرض: ${response.statusCode}'));
      }
    } catch (e) {
      throw e;

      emit(OffersError('خطأ في الاتصال: $e'));
    }
  }

  Future<void> _onDeleteOffer(
      DeleteOfferEvent event,
      Emitter<OffersState> emit,
      ) async {
    try {
      final response = await httpClient.delete(
        Uri.parse('${BASE_URL}deleteOffer/${event.offerId}'),
        headers: header,
      );
      print("${response.statusCode}deleteOffer");
      print("${response.statusCode}------------------------------deleteOffer");

      if (response.statusCode == 200) {
        print("${response.statusCode}deleteOffer");

        emit(OfferDeleted(event.offerId));

        add(LoadOffersEvent( type: "showAllOffers"));
      } else {
        emit(OffersError('فشل في حذف العرض: ${response.statusCode}'));
      }
    } catch (e) {
      throw e;

      emit(OffersError('خطأ في الاتصال: $e'));
    }
  }

  void _onSearchOffers(
      SearchOffersEvent event,
      Emitter<OffersState> emit,
      ) {
    _searchQuery = event.query;

    if (state is OffersLoaded) {
      final currentState = state as OffersLoaded;
      final filteredOffers = _applyFilters(currentState.offers, _searchQuery, _filterStatus);

      if (filteredOffers.isEmpty) {
        emit(OffersEmpty());
      } else {
        emit(OffersLoaded(currentState.offers, filteredOffers));
      }
    }
  }

  void _onFilterOffers(
      FilterOffersEvent event,
      Emitter<OffersState> emit,
      ) {
    _filterStatus = event.status;

    if (state is OffersLoaded) {
      final currentState = state as OffersLoaded;
      final filteredOffers = _applyFilters(currentState.offers, _searchQuery, _filterStatus);

      if (filteredOffers.isEmpty) {
        emit(OffersEmpty());
      } else {
        emit(OffersLoaded(currentState.offers, filteredOffers));
      }
    }
  }

  List<Offer> _applyFilters(List<Offer> offers, String searchQuery, String filterStatus) {
    return offers.where((offer) {
      final matchesSearch = searchQuery.isEmpty ||
          offer.description?.toLowerCase().contains(searchQuery.toLowerCase()) == true ||
          offer.offerItems.any((item) =>
              item.item.toLowerCase().contains(searchQuery.toLowerCase()));

      final matchesStatus = filterStatus == 'all' ||
          (filterStatus == 'active' && offer.isValid) ||
          (filterStatus == 'expired' && !offer.isValid);

      return matchesSearch && matchesStatus;
    }).toList();
  }
}