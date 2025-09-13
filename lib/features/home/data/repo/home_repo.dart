import 'package:dartz/dartz.dart';
import '../../../../core/network/api_helper.dart';
import '../../../../core/network/api_response.dart';
import '../../../../core/network/end_points.dart';
import '../../../auth/data/model/login_response_model.dart';
import '../model/meun_response_model.dart';
import '../model/past_sallre_respons_model.dart';

class HomeRepo {
  final ApiHelper apiHelper = ApiHelper();

  Future<Either<String, UserModel>> getUser() async {
    try {
      var response = await apiHelper.getRequest(
        endPoint: EndPoints.getUserData,
        isProtected: true,
      );
      if (response.status) {
        var data = response.data as Map<String, dynamic>;
        LoginResponseModel responseModel = LoginResponseModel.fromJson(data);
        return Right(responseModel.user!);
      } else {
        return Left(response.message);
      }
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, List<CategoryModel>>> getMenu() async {
    try {
      var response = await apiHelper.getRequest(
        endPoint: EndPoints.categories,
        isProtected: true,
      );
      if (response.status) {
        MenuResponseModel menu =
        MenuResponseModel.fromJson(response.data as Map<String, dynamic>);
        return Right(menu.categories ?? []);
      } else {
        return Left(response.message);
      }
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, List<BestSellerProduct>>> getBestSellers() async {
    try {
      var response = await apiHelper.getRequest(
        endPoint: EndPoints.bestSellerProducts,
        isProtected: true, // هنا خليتها false
      );

      if (response.status) {
        BestSellerResponseModel bestSeller =
        BestSellerResponseModel.fromJson(response.data as Map<String, dynamic>);
        return Right(bestSeller.bestSellerProducts ?? []);
      } else {
        return Left(response.message);
      }
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, bool>> addToFavorite(int productId) async {
    try {
      var response = await apiHelper.postRequest(
        endPoint: EndPoints.addToFavorite,
        data: {
          "product_id": productId,
        },
        isProtected: true,
      );

      if (response.status) {
        return Right(true);
      } else {
        return Left(response.message);
      }
    } catch (e) {
      return Left(e.toString());
    }
  }
}
