import 'package:ecommers_app/features/home/views/profile_views.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/corsel_wedget/corsel_wedget.dart';
import '../../../core/helper/My_Navigator.dart';
import '../../../core/utils/app_colore.dart';
import '../../auth/data/model/login_response_model.dart';
import '../../auth/views/login_views.dart';
import '../../slider/cubit/slider_cubit/slider_cubit.dart';
import '../../slider/cubit/slider_cubit/slider_state.dart';
import '../../slider/data/repo/slider_repo.dart';
import '../cubit/menu_cubit/menu_cubit.dart';
import '../cubit/menu_cubit/menu_state.dart';
import '../cubit/past_sallre_cubit/past_sallre_cubit.dart';
import '../cubit/past_sallre_cubit/past_sallre_state.dart';
import '../cubit/search_cubit/search_cubit.dart';
import '../cubit/search_cubit/search_state.dart';
import '../cubit/user_cubit/user_cubit.dart';
import '../cubit/user_cubit/user_state.dart';
import '../data/repo/home_repo.dart';
import 'category_products_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key, this.user});

  final UserModel? user;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => UserCubit()..controlUser(user)),
        BlocProvider(create: (context) => MenuCubit()..getMenu()),
        BlocProvider(
          create: (context) => PastSallreCubit(HomeRepo())..getPastSallre(),
        ),
        BlocProvider(create: (context) => SeliderCubit()..getSlider()),
        BlocProvider(create: (context) => SearchCubit()),
      ],
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.oraing,
          title: BlocBuilder<UserCubit, UserState>(
            builder: (context, state) {
              if (state is UserLoading) {
                return const CircularProgressIndicator();
              } else if (state is UserError) {
                return Text(state.error);
              } else if (state is UserSuccess) {
                return Text(state.user.email ?? '');
              } else {
                return const SizedBox();
              }
            },
          ),


        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              // خانة البحث
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: BlocBuilder<MenuCubit, MenuState>(
                  builder: (context, menuState) {
                    if (menuState is MenuSuccess) {
                      // نحدّث الكاتيجوريز في SearchCubit
                      BlocProvider.of<SearchCubit>(context).setCategories(menuState.categories);

                      return TextField(
                        decoration: InputDecoration(
                          hintText: "Search category...",
                          prefixIcon: const Icon(Icons.search),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onChanged: (query) {
                          BlocProvider.of<SearchCubit>(context).search(query);
                        },
                      );
                    }
                    return const SizedBox();
                  },
                ),
              ),
              const SizedBox(height: 10),

              // الكاتيجوريز حسب البحث
              BlocBuilder<SearchCubit, SearchState>(
                builder: (context, state) {
                  if (state is SearchLoading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is SearchError) {
                    return Center(child: Text(state.error));
                  } else if (state is SearchSuccess) {
                    return SizedBox(

                      height: 200,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: state.filteredCategories.length,
                        itemBuilder: (context, index) {
                          final category = state.filteredCategories[index];
                          return InkWell(
                            onTap: () {
                              MyNavigator.goTo(context, CategoryProductsView(categoryModel: category),
                              );
                            },


                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    height: 130,
                                    width: 130,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      color: Colors.grey.shade200,
                                      image: category.imagePath != null ? DecorationImage(
                                        image: NetworkImage(category.imagePath!),
                                        fit: BoxFit.cover,
                                      )
                                          : null,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    _mapCategoryName(category.title ?? '-'),
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  }
                  return const SizedBox();
                },
              ),

              const SizedBox(height: 20),
              // السلايدر

              CarsulSliderWidget(),

              const SizedBox(height: 20),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  "Reccomend",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),

              // البست سيلر
              BlocBuilder<PastSallreCubit, PastSallreState>(
                builder: (context, state) {
                  if (state is PastSallreLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  else if (state is PastSallreError)
                  {
                    return Center(child: Text(state.error));
                  }
                  else if (state is PastSallreSuccess)
                  {
                    final products = state.bestSellerProducts;
                    return GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: products.length,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.7,
                      ),
                      itemBuilder: (context, index) {
                        final product = products[index];
                        return Card(
                          margin: const EdgeInsets.all(8),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Image.network(product.imagePath ?? "",
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                  errorBuilder: (context, error, stackTrace) => const Icon(Icons.image),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(
                                  product.name ?? "No name",
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w600, fontSize: 14),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                child: Text(
                                  "${product.price ?? 0} EGP",
                                  style: const TextStyle(
                                      color: Colors.red,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  }
                  return const SizedBox();
                },
              ),
            ],
          ),
        ),
        bottomNavigationBar: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 5,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: AppColors.oraing,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                IconButton(
                  icon: const Icon(Icons.home),
                  onPressed: () {
                    MyNavigator.goTo(context, HomeView());
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.person),
                  onPressed: () {
                    MyNavigator.goTo(context, ProfileViews());
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

String _mapCategoryName(String title) {
  switch (title) {
    case "cat 1":
      return "prodact";
    case "cat 2":
      return "Pizza";
      case "cat 100":
      return "Snaks";
    case "cat 5":
      return "Meat";
    case "cat 10":
      return "Makaron";
    default:
      return title;
  }
}
