



import 'package:ecommers_app/core/utils/app_colore.dart';
import 'package:ecommers_app/core/utils/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
// import 'package:nti_todo/features/auth/cubit/login_cubit/Register_cubit.dart';
// import 'package:nti_todo/features/auth/cubit/login_cubit/Register_state.dart';
import '../../../core/helper/App_Validator.dart';
import '../../../core/translation/translation_key.dart';
import '../../../core/widget/Custm_Text_Form_Fild.dart';
import '../../../core/widget/Custm_Text_btm.dart';
import '../../../core/widget/Custm_btm.dart';
import '../cubit/reguster_cubit/register_cubit.dart';
import '../cubit/reguster_cubit/register_state.dart';
import 'login_views.dart';

class RegisterViews extends StatelessWidget {
  const   RegisterViews({super.key});

  @override

  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => RegisterCubit(),
      child: BlocConsumer<RegisterCubit,RegisterState>(

          listener: (context, state) {
            if (state is RegisterSuccess){
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => LoginViews()),
              );
            }
          },

          builder: ( context, state)
          {
            var Cubit = RegisterCubit.get(context);
            return Scaffold(
              appBar: AppBar(
                backgroundColor: AppColors.oraing,
              ),

              body: SingleChildScrollView(
                child: Form(
                  key: RegisterCubit.get(context).formKey,
                  child: Column(
                    children: [
                      Container(
                        height: 100,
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

                      SizedBox(height: 70,),

                      Column(
                        children: [
                      CustmTextFormFild(
                      validator: AppValidator.PhoneValidator,
                        controller: Cubit.phoneController,
                        hintText: 'Phone',
                        obscureText: false,
                        prefixIcon: IconButton(
                          onPressed: null,
                          icon: SvgPicture.asset(AppAssets.icons1),
                        ),
                        suffixIcon: null,
                      ),


                      SizedBox(height: 10,),
                          CustmTextFormFild(
                            validator: AppValidator.requiredValidator,
                            controller: Cubit.nameController,
                            hintText: 'Name',
                            obscureText: false,
                            prefixIcon: IconButton(
                              onPressed: null,
                              icon: SvgPicture.asset(AppAssets.icons1),
                            ),
                            suffixIcon: null,
                          ),


                          SizedBox(height: 10,),
                          CustmTextFormFild(
                            validator: AppValidator.validatorEmail,
                            controller: Cubit.emailController,
                            hintText: 'Email',
                            obscureText: false,
                            prefixIcon: IconButton(
                              onPressed: null,
                              icon: SvgPicture.asset(AppAssets.icons3),
                            ),
                            suffixIcon: null,
                          ),


                          SizedBox(height: 10,),


                          CustmTextFormFild(
                            validator: AppValidator.validatorPassword,
                            controller: Cubit.passwordController,
                            hintText: 'Password',
                            obscureText: Cubit.passwordSecure,
                            prefixIcon: IconButton(
                              onPressed: null,
                              icon: SvgPicture.asset(AppAssets.icons1),
                            ),
                            suffixIcon: IconButton(
                              onPressed: Cubit.changePasswordVisibility,
                              icon: SvgPicture.asset(AppAssets.icons3),
                            ),
                          ),


                          SizedBox(height: 10,),
                          CustmTextFormFild(
                            validator: (String? value)
                            {
                              return AppValidator.validatorPasswordConfirm(value, RegisterCubit.get(context).passwordController.text);
                            },
                            obscureText: Cubit.confirmPasswordSecure,
                            controller: Cubit.confirmPasswordController,
                            hintText: 'Password confirm',
                            prefixIcon: IconButton(
                              onPressed: null,
                              icon: SvgPicture.asset(AppAssets.icons1),
                            ),
                            suffixIcon: IconButton(
                              onPressed:Cubit.changePasswordVisibility ,

                              icon: SvgPicture.asset(AppAssets.icons3),
                            ),
                          ),

                          SizedBox(height: 10,),
                          state is RegisterLoading?
                          const CircularProgressIndicator()
                              :
                          CustmBtn(text: TranslationKeys.Register,
                              onPressed: RegisterCubit.get(context).onRegisterPressed
                          ),


                          SizedBox(height: 10,),


                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text('Already have an account?'),
                              SizedBox(width: 10,),
                              CustomTextBtn(text: 'Login', onPressed: ()
                              {
                                Navigator.push(context, MaterialPageRoute(builder: (context)=>LoginViews()));
                              }
                              )
                            ],
                          )

                          //
                          // TextButton(onPressed: ()
                          // {
                          //   goto(context, LoginViews());
                          // },
                          //     child: Text('Loging')
                          // ),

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
