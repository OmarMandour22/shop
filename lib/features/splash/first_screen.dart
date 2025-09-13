



import 'package:ecommers_app/core/helper/my_navigator.dart';
import 'package:ecommers_app/core/utils/app_colore.dart';
import 'package:ecommers_app/features/on_boarding/views/one_boarding.dart';
import 'package:flutter/material.dart';

import '../../core/utils/assets.dart';

class FirstScreen extends StatefulWidget {
  const FirstScreen({super.key});

  @override
  State<FirstScreen> createState() => _FirstScreenState();
}

class _FirstScreenState extends State<FirstScreen> {


  void initState()
  {
    super.initState();
    Future.delayed(
        Duration(seconds: 3),
            (){
          MyNavigator.goTo(context,OneBoarding() );
        }
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Container(
        color: AppColors.oraing,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              AppAssets.Capa,
              height: 70,
              width: 500,
            ),
            SizedBox(height: 10,),
            Image.asset(
              AppAssets.Logo,
              height: 70,
              width: 500,
            ),

          ],
        ),
      ),
    );
  }
}
