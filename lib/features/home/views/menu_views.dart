



import 'package:ecommers_app/core/helper/My_Navigator.dart';
import 'package:ecommers_app/core/utils/app_colore.dart';
import 'package:ecommers_app/core/utils/assets.dart';
import 'package:ecommers_app/features/home/views/category_products_view.dart';
import 'package:flutter/material.dart';

class MenuViews extends StatelessWidget {
  const MenuViews({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      
      appBar: AppBar(
        
        title: Text('Menu'),
        
        backgroundColor: AppColors.oraing,
        actions: [
          Container(
            child: IconButton(onPressed: (){},
                icon: Icon(Icons.shopping_cart_outlined)

            ),

            decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(20)

            ),
          )
        ],
      ),
      
      body: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Container(

          child: Row(
            children: [
              Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20)
                    ),
                    child: IconButton(onPressed: ()
                    {
                     // MyNavigator.goTo(context, CategoryProductsView(categoryModel: ))
                    }, 
                        
                        icon: Image.asset(AppAssets.Snacks,
                        height: 80,
                          width: 80,
                        )
                    ),
                  ),
                  Text('Snacks')
                ],
                
              ),
        
              SizedBox(width: 10,),
        
              Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20)
                    ),
                    child: IconButton(onPressed: (){},
        
                        icon: Image.asset(AppAssets.meals,
                          height: 80,
                          width: 80,
                        )
                    ),
                  ),
                  Text('Meals')
                ],
        
              ),
        
              SizedBox(width: 10,),
        
              Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20)
                    ),
                    child: IconButton(onPressed: (){},
        
                        icon: Image.asset(AppAssets.Vegan,
                          height: 80,
                          width: 80,
                        )
                    ),
                  ),
                  Text('Vegan')
                ],
        
              ),
        
              SizedBox(width: 10,),
        
              Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20)
                    ),
                    child: IconButton(onPressed: (){},
        
                        icon: Image.asset(AppAssets.Desserts,
                          height: 80,
                          width: 80,
                        )
                    ),
                  ),
                  Text('Desserts')
                ],
        
              ),
        
        
              SizedBox(width: 10,),
        
              Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20)
                    ),
                    child: IconButton(onPressed: (){},
        
                        icon: Image.asset(AppAssets.Drinks,
                          height: 80,
                          width: 80,
                        )
                    ),
                  ),
                  Text('Drinks')
                ],
        
              ),
        
        
        
        
        
            ],
          
          ),
        ),
      ),
      
      
    );
  }
}
