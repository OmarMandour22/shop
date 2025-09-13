




import 'package:ecommers_app/core/utils/app_colore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

import '../../../core/helper/App_Validator.dart';
import '../../../core/helper/App_pop_up.dart';
import '../../../core/helper/My_Navigator.dart';
import '../../../core/translation/translation_key.dart';
import '../../../core/utils/assets.dart';
import '../../../core/widget/Custm_Text_Form_Fild.dart';
import '../../../core/widget/Custm_Text_btm.dart';
import '../../../core/widget/Custm_btm.dart';
import '../../home/views/home_views.dart';
import '../cubit/login_cubit/login_cubit.dart';
import '../cubit/login_cubit/login_state.dart';
import 'Register_views.dart';

class LoginViews extends StatefulWidget {
  const LoginViews({super.key});

  @override
  State<LoginViews> createState() => _LoginViewsState();
}

class _LoginViewsState extends State<LoginViews> {
  @override
  Widget build(BuildContext context) {

    return BlocProvider(
      create: (BuildContext context) =>LoginCubit(),
      child: BlocConsumer<LoginCubit,LoginState>(

          listener: (context, state) {
            if (state is LoginSuccess) {
              MyNavigator.goTo(context, HomeView(user: state.userModel,), type: NavigatorType.pushAndRemoveUntil);
            }
            else if( state is LoginError)
            {
              AppPopUp.showSnackBar(state.error, context);
            }
          },

          builder: ( context, state)
          {
            var Cubit = LoginCubit.get(context);
            return Scaffold(
              appBar: AppBar(
                backgroundColor: AppColors.oraing,

              ),

              body: SingleChildScrollView(
                child: Form(
                  key: LoginCubit.get(context).formKey,
                  child: Column(
                    children: [
                      Container(
                        height: 200,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.only(
                            bottomRight: Radius.circular(20),
                            bottomLeft: Radius.circular(20),
                          ),
                          //
                          // image: DecorationImage(image: AssetImage(AppAssets.Capa),
                          //   fit: BoxFit.cover,
                          // ),
                        ),
                      ),
                      SizedBox(height: 5,),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Container(
                              child: Text('Wealcome',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w900
                              ),
                              )
                          ),
                        ],
                      ),


                      SizedBox(height: 20,),

                      Column(

                        children: [
                          CustmTextFormFild(
                            validator: AppValidator.validatorEmail,
                            controller: Cubit.usernameController,
                            hintText: 'user Name',
                            obscureText: false,
                            prefixIcon: IconButton(
                              onPressed: null,
                              icon: SvgPicture.asset(AppAssets.showoff),
                            ),
                            suffixIcon: null,
                          ),


                          SizedBox(height: 10,),


                          CustmTextFormFild(
                            validator: AppValidator.validatorPassword,
                            controller: Cubit.passwordController ,
                            hintText: 'Password',
                            obscureText: Cubit.passwordSecure,
                            prefixIcon: IconButton(
                              onPressed: null,
                              icon: SvgPicture.asset(AppAssets.icons3),
                            ),
                            suffixIcon: IconButton(
                              onPressed: Cubit.changePasswordVisibility,

                              icon: Image.asset(AppAssets.showoff),
                            ),
                          ),


                          SizedBox(height: 10,),
                          state is LoginLoading?
                          const CircularProgressIndicator()
                              :
                          CustmBtn(text: TranslationKeys.Loging,
                              onPressed: LoginCubit.get(context).login
                          ),

                          SizedBox(height: 20,),
                          Text('By continuing, you agree yo \n Terms of Use and Privacy Policy'),
                          SizedBox(width:8,),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text('Create an account?'),
                              SizedBox(width:8,),
                              CustomTextBtn(text: 'Register',
                                  onPressed: ()
                                  {
                                    Navigator.push(context, MaterialPageRoute(builder: (context)=>RegisterViews()));
                                  }
                              )
                            ],
                          )


                        ],
                      ),

                    ],
                  ),
                ),
              ),
            );
          }
      ),
    );
  }
}
