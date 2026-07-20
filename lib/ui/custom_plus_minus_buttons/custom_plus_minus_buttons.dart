// import 'package:flutter/material.dart';
// import 'package:pharmacy_application/helper/sizes.dart';
// import 'package:pharmacy_application/ui/cart/provider_put_add_cart.dart';
// import 'package:pharmacy_application/ui/cart/provider_shopping_cart_complete.dart';
// import 'package:pharmacy_application/ui/colors/primary_color.dart';
// import 'package:provider/provider.dart';

// class CustomPlusMinusButtons extends StatefulWidget {
//   const CustomPlusMinusButtons({super.key});

//   @override
//   State<CustomPlusMinusButtons> createState() => _CustomPlusMinusButtonsState();
// }

// class _CustomPlusMinusButtonsState extends State<CustomPlusMinusButtons> {

//   int number = 0;
//   @override
//   Widget build(BuildContext context) {
//     final cartProvider = Provider.of<ProviderShoppingCartComplete>(context);

//     final putProvider = Provider.of<ProviderPutAddCart>(context, listen: false);
//      if (cartProvider.myDatum == null) {
//       return const SizedBox();
//     }

//     return Row(
//       children: [
//         Container(
//           width: CustomSizes.customW(context) * .09,
//           height: CustomSizes.customH(context) * .04,
//           child: Center(
//             child: IconButton(
//               padding: EdgeInsets.zero,
//               icon: Icon(
//                 Icons.remove,
//                 size: CustomSizes.customW(context) * .08,
//                 color: PrimaryColor().secondaryColor,
//               ),
//               onPressed: number > 0
//                   ? () {
//                       setState(() {
//                         number--;
//                       });
//                     }
//                   : null,
//             ),
//           ),
//           decoration: BoxDecoration(
//             color: number > 0 ? PrimaryColor().primeryColor : Colors.grey,
//             borderRadius: BorderRadius.circular(8),
//           ),
//         ),
//         SizedBox(width: CustomSizes.customW(context) * .03),
//         Text('$number'),
//         SizedBox(width: CustomSizes.customW(context) * .03),
//         Container(
//           width: CustomSizes.customW(context) * .09,
//           height: CustomSizes.customH(context) * .04,
//           child: Center(
//             child: IconButton(
//               padding: EdgeInsets.zero,
//               onPressed: () {
//                 setState(() {
//                   number++;
//                 });
//               },
//               icon: Icon(
//                 Icons.add,
//                 size: CustomSizes.customW(context) * .08,
//                 color: PrimaryColor().secondaryColor,
//               ),
//             ),
//           ),
//           decoration: BoxDecoration(
//             color: PrimaryColor().primeryColor,
//             borderRadius: BorderRadius.circular(8),
//           ),
//         ),
//       ],
//     );
//   }
// }
// import 'package:flutter/material.dart';
// import 'package:pharmacy_application/helper/sizes.dart';
// import 'package:pharmacy_application/ui/cart/provider_put_add_cart.dart';
// import 'package:pharmacy_application/ui/cart/provider_shopping_cart_complete.dart';
// import 'package:pharmacy_application/ui/colors/primary_color.dart';
// import 'package:provider/provider.dart';

// class CustomPlusMinusButtons extends StatelessWidget {
//   const CustomPlusMinusButtons({
//     super.key,
//     required this.productId,
//     required this.quantity,
//   });

//   final int productId;
//   final int quantity;

//   @override
//   Widget build(BuildContext context) {
//     final putProvider = Provider.of<ProviderPutAddCart>(context, listen: false);

//     final cartProvider = Provider.of<ProviderShoppingCartComplete>(context);

//     return Row(
//       children: [
//         Container(
//           width: CustomSizes.customW(context) * .09,
//           height: CustomSizes.customH(context) * .04,
//           decoration: BoxDecoration(
//             color: quantity > 0 ? PrimaryColor().primeryColor : Colors.grey,
//             borderRadius: BorderRadius.circular(8),
//           ),
//           child: IconButton(
//             padding: EdgeInsets.zero,
//             icon: Icon(
//               Icons.remove,
//               size: CustomSizes.customW(context) * .08,
//               color: PrimaryColor().secondaryColor,
//             ),
//             onPressed: quantity > 0
//                 ? () async {
//                     await putProvider.patchData(
//                       context,
//                       productId,
//                       quantity - 1,
//                     );
//                     await cartProvider.getResponse();
//                   }
//                 : null,
//           ),
//         ),

//         SizedBox(width: CustomSizes.customW(context) * .03),

//         Text('$quantity'),

//         SizedBox(width: CustomSizes.customW(context) * .03),

//         Container(
//           width: CustomSizes.customW(context) * .09,
//           height: CustomSizes.customH(context) * .04,
//           decoration: BoxDecoration(
//             color: PrimaryColor().primeryColor,
//             borderRadius: BorderRadius.circular(8),
//           ),
//           child: IconButton(
//             padding: EdgeInsets.zero,
//             onPressed: () async {
//               await putProvider.patchData(context, productId, quantity + 1);
//               await cartProvider.getResponse();
//             },
//             icon: Icon(
//               Icons.add,
//               size: CustomSizes.customW(context) * .08,
//               color: PrimaryColor().secondaryColor,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }
// import 'package:flutter/material.dart';
// import 'package:pharmacy_application/helper/sizes.dart';
// import 'package:pharmacy_application/ui/cart/provider_put_add_cart.dart';
// import 'package:pharmacy_application/ui/cart/provider_shopping_cart_complete.dart';
// import 'package:pharmacy_application/ui/colors/primary_color.dart';
// import 'package:provider/provider.dart';

// class CustomPlusMinusButtons extends StatelessWidget {
//   const CustomPlusMinusButtons({super.key, required this.productId});

//   final int productId;

//   @override
//   Widget build(BuildContext context) {
//     final putProvider = Provider.of<ProviderPutAddCart>(context, listen: false);

//     final cartProvider = Provider.of<ProviderShoppingCartComplete>(context);

//     int quantity = 0;

//     if (cartProvider.myDatum != null) {
//       for (var item in cartProvider.myDatum!.data.items) {
//         if (item.productId == productId) {
//           quantity = item.quantity;
//           break;
//         }
//       }
//     }

//     return Row(
//       children: [
//         Container(
//           width: CustomSizes.customW(context) * .09,
//           height: CustomSizes.customH(context) * .04,
//           decoration: BoxDecoration(
//             color: quantity > 0 ? PrimaryColor().primeryColor : Colors.grey,
//             borderRadius: BorderRadius.circular(8),
//           ),
//           child: IconButton(
//             padding: EdgeInsets.zero,
//             icon: Icon(
//               Icons.remove,
//               size: CustomSizes.customW(context) * .08,
//               color: PrimaryColor().secondaryColor,
//             ),
//             onPressed: quantity > 0
//                 ? () async {
//                     await putProvider.patchData(
//                       context,
//                       productId,
//                       quantity - 1,
//                     );

//                     await cartProvider.getResponse();
//                   }
//                 : null,
//           ),
//         ),

//         SizedBox(width: CustomSizes.customW(context) * .03),

//         Text(
//           '$quantity',
//           style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
//         ),

//         SizedBox(width: CustomSizes.customW(context) * .03),

//         Container(
//           width: CustomSizes.customW(context) * .09,
//           height: CustomSizes.customH(context) * .04,
//           decoration: BoxDecoration(
//             color: PrimaryColor().primeryColor,
//             borderRadius: BorderRadius.circular(8),
//           ),
//           child: IconButton(
//             padding: EdgeInsets.zero,
//             onPressed: () async {
//               await putProvider.patchData(context, productId, quantity + 1);

//               await cartProvider.getResponse();
//             },
//             icon: Icon(
//               Icons.add,
//               size: CustomSizes.customW(context) * .08,
//               color: PrimaryColor().secondaryColor,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:pharmacy_application/helper/sizes.dart';
import 'package:pharmacy_application/ui/cart/provider_put_add_cart.dart';
import 'package:pharmacy_application/ui/cart/provider_shopping_cart_complete.dart';
import 'package:pharmacy_application/ui/colors/primary_color.dart';
import 'package:provider/provider.dart';

class CustomPlusMinusButtons extends StatelessWidget {
  const CustomPlusMinusButtons({super.key, required this.productId});

  final int productId;

  @override
  Widget build(BuildContext context) {
    final putProvider = Provider.of<ProviderPutAddCart>(context, listen: false);

    final cartProvider = Provider.of<ProviderShoppingCartComplete>(context);

    int quantity = 0;

    if (cartProvider.myDatum != null) {
      for (var item in cartProvider.myDatum!.data.items) {
        print("item id = ${item.productId}");
        print("product id = $productId");

        if (item.productId == productId) {
          quantity = item.quantity;
        }
      }
    }

    print("quantity final = $quantity");

    return Row(
      children: [
        Container(
          width: CustomSizes.customW(context) * .09,
          height: CustomSizes.customH(context) * .04,
          decoration: BoxDecoration(
            color: quantity > 0 ? PrimaryColor().primeryColor : Colors.grey,
            borderRadius: BorderRadius.circular(8),
          ),
          child: IconButton(
            padding: EdgeInsets.zero,
            icon: Icon(
              Icons.remove,
              size: CustomSizes.customW(context) * .08,
              color: PrimaryColor().secondaryColor,
            ),
            onPressed: quantity > 0
                ? () async {
                    await putProvider.patchData(
                      context,
                      productId,
                      quantity - 1,
                    );

                    await cartProvider.getResponse();
                  }
                : null,
          ),
        ),

        SizedBox(width: CustomSizes.customW(context) * .03),

        Text('$quantity'),

        SizedBox(width: CustomSizes.customW(context) * .03),

        Container(
          width: CustomSizes.customW(context) * .09,
          height: CustomSizes.customH(context) * .04,
          decoration: BoxDecoration(
            color: PrimaryColor().primeryColor,
            borderRadius: BorderRadius.circular(8),
          ),
          child: IconButton(
            padding: EdgeInsets.zero,
            onPressed: quantity > 0
                ? () async {
                    await putProvider.patchData(
                      context,
                      productId,
                      quantity + 1,
                    );

                    await cartProvider.getResponse();
                  }
                : null,
            icon: Icon(
              Icons.add,
              size: CustomSizes.customW(context) * .08,
              color: PrimaryColor().secondaryColor,
            ),
          ),
        ),
      ],
    );
  }
}
