



import 'package:ecommers_app/core/utils/app_colore.dart';
import 'package:ecommers_app/features/on_boarding/views/three_boarding.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../core/helper/my_navigator.dart';
import '../../../core/translation/translation_key.dart';
import '../../../core/utils/assets.dart';
import '../../../core/widget/Custm_btm.dart';

class TwoBoarding extends StatefulWidget {
  const TwoBoarding({super.key});

  @override
  State<TwoBoarding> createState() => _TwoBoardingState();
}

class _TwoBoardingState extends State<TwoBoarding> {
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
            Image.asset(AppAssets.pizzee,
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
                    IconButton(onPressed: (){}, icon: Image.asset(AppAssets.cardicon)),
                    SizedBox(height: 10,),
                    IconButton(onPressed: (){}, icon: Image.asset(AppAssets.easypayment)),
                    SizedBox(height: 20,),
                    Text('Lorem ipsum dolor sit amet, conse ctetur\nadipiscing elit, sed do eiusmod tempor\nincididunt ut labore et dolore magna.'
                      , style: TextStyle(fontSize: 15),),
                    SizedBox(height: 10,),


                    CustmBtn(text: TranslationKeys.next, onPressed: ()=> MyNavigator.goTo(context, ThreeBoarding()  ))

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
