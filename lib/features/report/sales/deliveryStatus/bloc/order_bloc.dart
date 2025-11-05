// bloc/order_bloc.dart
import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

import '../../../../../core/strings/url.dart';
import '../../../../purchase/domain/repositories/order_repository.dart';
import '../order_model.dart';
import 'order_event.dart';
import 'order_state.dart';

class OrderBloc extends Bloc<OrderEvent, OrderState> {
  final http.Client httpClient;

  OrderResponse? _allOrders;

  OrderBloc({ required this.httpClient}) : super(OrderInitial()) {
    on<FetchOrdersEvent>((event, emit) async {
      emit(OrderLoading());
      try {
        _allOrders = await fetchOrders();
        emit(OrderLoaded(_allOrders!));
      } catch (e) {
        emit(OrderError(e.toString()));
      }
    });

    on<FilterOrdersEvent>((event, emit) {
      if (_allOrders != null) {
        final filteredData = _applyFilter(_allOrders!.data, event.filterType);
        final filteredResponse = OrderResponse(
          success: _allOrders!.success,
          filterType: event.filterType.name,
          data: filteredData,
        );
        emit(OrderLoaded(filteredResponse, currentFilter: event.filterType));
      }
    });
  }

  List<Order> _applyFilter(List<Order> orders, OrderFilterType filterType) {
    switch (filterType) {
      case OrderFilterType.received:
        return orders.where((order) => order.orderType == 'received').toList();
      case OrderFilterType.notReceived:
        return orders.where((order) => order.orderType == 'not_received').toList();
      case OrderFilterType.all:
      default:
        return orders;
    }
  }
  Future<OrderResponse> fetchOrders({OrderFilterType? filterType}) async {
    try {
      final response = await httpClient.get(
        Uri.parse('${BASE_URL}reports/sales/deliveryStatus'),
        headers: header,
      );
      print("${response.statusCode}------------------------------deliveryStatus");

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = json.decode(response.body);
        return OrderResponse.fromJson(responseData);
        } else {
          throw Exception('Failed to load orders');
        }
    } catch (e) {
      throw e;
    }
  }
  }

