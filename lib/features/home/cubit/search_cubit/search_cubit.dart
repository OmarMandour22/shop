// search_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/model/meun_response_model.dart';
import 'search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit() : super(SearchInitial());

  List<CategoryModel> allCategories = [];

  // نحدد بيانات الكاتيجوريز الأساسية
  void setCategories(List<CategoryModel> categories) {
    allCategories = categories;
    emit(SearchSuccess(filteredCategories: allCategories));
  }

  // البحث حسب النص
  void search(String query) {
    if (query.isEmpty) {
      emit(SearchSuccess(filteredCategories: allCategories));
    } else {
      final filtered = allCategories
          .where((cat) =>
      cat.title?.toLowerCase().contains(query.toLowerCase()) ?? false)
          .toList();
      emit(SearchSuccess(filteredCategories: filtered));
    }
  }
}
