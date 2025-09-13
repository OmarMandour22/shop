import 'package:carousel_slider/carousel_controller.dart';
import 'package:ecommers_app/features/slider/cubit/slider_cubit/slider_state.dart';
import 'package:ecommers_app/features/slider/data/repo/slider_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SeliderCubit extends Cubit<SliderState>{
  SeliderCubit():super(SliderInitial());
  static SeliderCubit get(context)=>BlocProvider.of(context);
  int currentIndex = 0;
  final CarouselSliderController controller = CarouselSliderController();
  getSlider()async{
    SliderRepo sliderRepo = SliderRepo();
    emit(SliderLoading());
    var response =await sliderRepo.getSliders();
    response.fold((error) {
      emit(SliderError(error: error));
    }, (data) {
      emit(SliderSuccess(data: data));
    });
  }

  void onPageChanged(index,reason) {
    currentIndex = index;
  }
}