import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../features/home/views/corsel_item.dart';
import '../../features/slider/cubit/slider_cubit/slider_cubit.dart';
import '../../features/slider/cubit/slider_cubit/slider_state.dart';
class CarsulSliderWidget extends StatelessWidget {
  const CarsulSliderWidget({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SeliderCubit,SliderState>(
      builder: (context, state) {
        if (state is SliderLoading) {
          return Center(
            child: CircularProgressIndicator(),
          );
        }
        else if (state is SliderSuccess) {
          final cubit = SeliderCubit.get(context);
          return CarouselSlider.builder(
            carouselController: cubit.controller,
            itemCount: state.data.length,
            itemBuilder: (context, index, realIndex) {
              return CrasulSliderItem(
                slider: state.data[index],
                activeIndex: index,
                count: state.data.length,
              );
            },
            options: CarouselOptions(
              height: 138,
              autoPlay: true,
              viewportFraction: 1.0,
              enlargeCenterPage: false,
              onPageChanged: cubit.onPageChanged,
            ),
          );
        } else if (state is SliderError) {
          return SizedBox(
              height: 128,
              child: Center(child: Text(state.error),));
        }
        else {
          return Container();
        }
      }
    );

  }

}