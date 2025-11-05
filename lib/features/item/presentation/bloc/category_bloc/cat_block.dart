import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import '../../../../../core/strings/url.dart';
import 'cat_event.dart';
import 'category_list_model.dart';
import 'category_state.dart';

class CategoryBloc extends Bloc<CategoryEvent, CategoryState> {
  CategoryBloc() : super(CategoryInitial()) {
    on<FetchCategoriesEvent>(_onFetchCategories);
  }

  Future<void> _onFetchCategories(FetchCategoriesEvent event, Emitter<CategoryState> emit) async {
    emit(CategoryLoading());
    try {
      final response = await http.get(Uri.parse( "${BASE_URL}lastLevel"),headers: header);

      if (response.statusCode == 200) {
        final List data = json.decode(response.body);
        final categories = data.map((e) => CategoryModel.fromJson(e)).toList();
        emit(CategoryLoaded(categories));
      } else {
        emit(CategoryError("خطأ في تحميل البيانات"));
      }
    } catch (e) {
      emit(CategoryError("فشل الاتصال: $e"));
    }
  }
}
