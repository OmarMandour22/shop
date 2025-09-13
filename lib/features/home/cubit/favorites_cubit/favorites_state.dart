import '../../data/model/meun_response_model.dart';

abstract class FavoritesState {}

class FavoritesInitial extends FavoritesState {}

class FavoritesLoading extends FavoritesState {}

class FavoritesSuccess extends FavoritesState {
  final List<ProductModel> favorites;
  FavoritesSuccess(this.favorites);
}

class FavoritesError extends FavoritesState {
  final String error;
  FavoritesError(this.error);
}
