// import 'package:flutter/material.dart';
// import '../data/model/past_sallre_respons_model.dart';
//
// class ProductDetailsView extends StatelessWidget {
//   final BestSellerProducts product;
//
//   const ProductDetailsView({super.key, required this.product});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text(product.name ?? "Details")),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // صورة المنتج
//             Center(
//               child: Image.network(product.imagePath ?? "",
//                 height: 200,
//                 errorBuilder: (context, error, stackTrace) =>
//                 const Icon(Icons.image, size: 100),
//               ),
//             ),
//             const SizedBox(height: 20),
//
//             // اسم المنتج
//             Text(product.name ?? "No name",
//
//               style: const TextStyle(
//                   fontSize: 20, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 10),
//
//             // السعر
//             Text(
//               "${product.price ?? 0} EGP",
//               style: const TextStyle(
//                   fontSize: 18,
//                   color: Colors.red,
//                   fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 10),
//
//             // التقييم
//             Row(
//               children: [
//                 const Icon(Icons.star, color: Colors.orange),
//                 Text("${product.rating ?? 0}/5"),
//               ],
//             ),
//             const SizedBox(height: 20),
//
//             // الوصف
//             Text(
//               product.description ?? "No description available.",
//               style: const TextStyle(fontSize: 16),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
