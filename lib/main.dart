import 'package:ecommers_app/features/auth/views/login_views.dart';
import 'package:ecommers_app/features/splash/first_screen.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'features/home/cubit/favorites_cubit/favorites_cubit.dart';
import 'features/home/cubit/user_cubit/user_cubit.dart';
import 'features/home/cubit/car_cubit/car_cubit.dart';   // ✅ الكارت
import 'features/home/views/home_views.dart';
import 'features/order/cubit/order_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final sharedPref = await SharedPreferences.getInstance();
  final accessToken = sharedPref.getString('access_token');

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<FavoritesCubit>(
          create: (context) => FavoritesCubit(),
        ),
        BlocProvider<UserCubit>(
          create: (_) => UserCubit()..controlUser(null),
        ),
        BlocProvider<CartCubit>(   // ✅ إضافة الكارت
          create: (_) => CartCubit(),
        ),
        BlocProvider<OrdersCubit>( // ✅ إضافة الأوردرز
          create: (_) => OrdersCubit(),
        ),
      ],
      child: MyApp(
        isLoggedIn: accessToken != null,
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;

  const MyApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: isLoggedIn ? const HomeView() : const FirstScreen(),
    );
  }
}
