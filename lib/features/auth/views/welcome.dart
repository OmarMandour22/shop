

import 'package:ecommers_app/core/helper/my_navigator.dart';
import 'package:ecommers_app/core/translation/translation_key.dart';
import 'package:ecommers_app/core/widget/Custm_btm.dart';
import 'package:ecommers_app/features/auth/views/login_views.dart';
import 'package:ecommers_app/features/auth/views/register_views.dart';
import 'package:flutter/material.dart';

import '../../../core/utils/app_colore.dart';
import '../../../core/utils/assets.dart';

class Welcome extends StatefulWidget {
  const Welcome({super.key});

  @override
  State<Welcome> createState() => _WelcomeState();
}

class _WelcomeState extends State<Welcome> {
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
              height: 150,
              width: 500,
            ),
            SizedBox(height: 10,),
            Image.asset(
              AppAssets.Logo,
              height: 70,
              width: 500,
            ),
            SizedBox(height: 30,),
            Text('Lorem ipsum dolor sit amet, consectetur\nadipiscing elit, sed do eiusmod.',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),

            ),

            SizedBox(height: 30,),

            CustmBtn(text: TranslationKeys.Loging, onPressed: (){ MyNavigator.goTo(context, LoginViews());
            }
            ),
            SizedBox(height: 20,),

            CustmBtn(text: TranslationKeys.Register, onPressed: (){ MyNavigator.goTo(context, RegisterViews());
            }
            )


          ],
        ),
      ),
    );
  }
}
