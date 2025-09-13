


import 'package:flutter/material.dart';
import '../utils/app_colore.dart';

class CustmBtn extends StatelessWidget {
  const CustmBtn({super.key, required this.text, required this.onPressed});

  final String text;
  final  void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return  SizedBox(
      width: double.infinity,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(50)
        ),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.oraing,
              // shape: BeveledRectangleBorder(
              //     borderRadius: BorderRadius.circular(38)
              // ),
              padding: const EdgeInsets.all(4),
              shadowColor: AppColors.primary,
              elevation: 10
          ),
          onPressed: onPressed ,
        
          child: Text(  text,
            style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.w600,
                color: AppColors.white
            ),
          ),
        ),
      ),
    );
  }
}
