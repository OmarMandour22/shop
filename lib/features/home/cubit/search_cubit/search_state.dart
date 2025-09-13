// search_state.dart
import '../../data/model/meun_response_model.dart';

abstract class SearchState {}

class SearchInitial extends SearchState {}

class SearchLoading extends SearchState {}

class SearchError extends SearchState {
  final String error;
  SearchError({required this.error});
}

class SearchSuccess extends SearchState {
  final List<CategoryModel> filteredCategories;
  SearchSuccess({required this.filteredCategories});
}
