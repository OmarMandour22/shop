import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import '../../../../core/network/api_helper.dart';
import '../../../../core/network/api_response.dart';
import '../../../../core/network/end_points.dart';
import '../model/slider_model.dart';

class SliderRepo {
  ApiHelper apiHelper = ApiHelper();

  Future<Either<String, List<Sliders>>> getSliders() async {
    try {
      var response = await apiHelper.getRequest(
        endPoint: EndPoints.sliders,
        isProtected: false,
      );

      if (response.status) {
        SliderModel sliderModel =SliderModel.fromJson(response.data as Map<String,dynamic>);
        return Right(sliderModel.sliders!);
      } else {
        return Left(response.message);
      }
    } catch (e) {
      return Left(ApiResponse.fromError(e).message);
    }
  }
}
