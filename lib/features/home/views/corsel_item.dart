import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommers_app/core/utils/app_colore.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../slider/data/model/slider_model.dart';

class CrasulSliderItem extends StatelessWidget {
  const CrasulSliderItem({super.key,
    required this.slider,
    required this.activeIndex,
    required this.count
  });
  final Sliders slider;
  final int activeIndex;
  final int count;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 25, ),
      child: Container(
        height: 138,
        width: 323,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Stack(
            children:[
              Row(
                children: [
                  Container(
                    height: 128,
                    width: 161.5,
                    decoration: BoxDecoration(
                      color: AppColors.oraing,
                      borderRadius: BorderRadius.only(topLeft: Radius.circular(20),
                        bottomLeft: Radius.circular(20),),
                    ),
                    child: Padding(
                      padding:EdgeInsets.symmetric(horizontal: 17,vertical: 18),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(slider.title??'No Offer',style: TextStyle(
                              fontWeight: FontWeight.w400,
                              fontSize: 16,
                              color: AppColors.white
                          ),),
                          Flexible(
                            child: Text(
                              slider.description ?? '0%',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 28,
                                color: AppColors.white,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  Container(
                    height: 128,
                    width: 145,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(20),
                        bottomRight: Radius.circular(20),
                      ),
                      image: DecorationImage(
                        fit: BoxFit.cover,
                        image: CachedNetworkImageProvider(
                          slider.imagePath ?? '',
                        ),
                      ),
                    ),
                  )
                ],
              ),


              Align(
                alignment: Alignment.bottomCenter,
                child: AnimatedSmoothIndicator(
                  activeIndex:activeIndex,
                  count: count,
                  effect: WormEffect(
                    activeDotColor:AppColors.oraing,
                    dotColor: AppColors.white,
                    dotHeight: 4,
                    dotWidth: 20,
                    spacing: 4,
                    radius: 12,
                  ),
                ),
              )
            ]
        ),
      ),
    );
  }
}
