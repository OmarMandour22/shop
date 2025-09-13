import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/model/past_sallre_respons_model.dart';
import '../../data/repo/home_repo.dart';
import 'past_sallre_state.dart';

class PastSallreCubit extends Cubit<PastSallreState> {
  final HomeRepo repo;

  PastSallreCubit(this.repo) : super(PastSallreInitial());

  // Static helper عشان نقدر نجيب Cubit من الـ context بسهولة
  static PastSallreCubit get(context) => BlocProvider.of(context);

  // جلب بيانات Best Sellers
  Future<void> getPastSallre() async {
    emit(PastSallreLoading());

    final response = await repo.getBestSellers();

    response.fold(
          (error) {
        print("Best Sellers Error: $error"); // هتطبع أي error في الـ console
        emit(PastSallreError(error: error));
      },
          (products) {
        print("Best Sellers Count: ${products.length}"); // هتطبع عدد المنتجات
        emit(PastSallreSuccess(bestSellerProducts: products));
      },
    );
  }
}
