
import '../../data/model/meun_response_model.dart';
import '../../data/model/past_sallre_respons_model.dart';

abstract class PastSallreState {}

class PastSallreInitial extends PastSallreState {}

class PastSallreLoading extends PastSallreState {}

class PastSallreError extends PastSallreState {
  final String error;
  PastSallreError({required this.error});
}

class PastSallreSuccess extends PastSallreState {
  final List<BestSellerProduct> bestSellerProducts;
  PastSallreSuccess({required this.bestSellerProducts});
}