


import 'package:ecommers_app/core/helper/my_navigator.dart';
import 'package:ecommers_app/core/utils/app_colore.dart';
import 'package:ecommers_app/core/utils/assets.dart';
import 'package:ecommers_app/core/widget/Custm_btm.dart';
import 'package:ecommers_app/features/on_boarding/views/two_boarding.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../core/translation/translation_key.dart';

class OneBoarding extends StatefulWidget {
  const OneBoarding({super.key});

  @override
  State<OneBoarding> createState() => _OneBoardingState();
}

class _OneBoardingState extends State<OneBoarding> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.oraing,
      ),

      body: Container(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
           Image.asset(AppAssets.cofee,
           height: 350,
             width: 350,
             fit: BoxFit.cover,
           ),

            SizedBox(height: 10,),

            Padding(
              padding: const EdgeInsets.all(38.0),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30)
                ),
                child: Column(
                  children: [
                    IconButton(onPressed: (){}, icon: Image.asset(AppAssets.icons1)),
                    SizedBox(height: 10,),
                    IconButton(onPressed: (){}, icon: Image.asset(AppAssets.orderforfood)),
                    SizedBox(height: 20,),
                    Text('Lorem ipsum dolor sit amet, conse ctetur\nadipiscing elit, sed do eiusmod tempor\nincididunt ut labore et dolore magna.'
                      , style: TextStyle(fontSize: 15),),
                    SizedBox(height: 10,),


                    CustmBtn(text: TranslationKeys.next, onPressed: ()=> MyNavigator.goTo(context, TwoBoarding() ),

                    )

                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
