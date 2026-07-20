import 'package:flutter/material.dart';
import 'package:pharmacy_application/helper/sizes.dart';
import 'package:pharmacy_application/ui/cart/provider_put_add_cart.dart';
import 'package:pharmacy_application/ui/cart/provider_shopping_cart_complete.dart';
import 'package:pharmacy_application/ui/colors/primary_color.dart';
import 'package:provider/provider.dart';

// class CustomPlusMinusIcon extends StatefulWidget {
//   const CustomPlusMinusIcon({super.key, required this.index});
//   final int index;
//   @override
//   State<CustomPlusMinusIcon> createState() => _CustomPlusMinusIconState();
// }

// class _CustomPlusMinusIconState extends State<CustomPlusMinusIcon> {
//   @override
//   Widget build(BuildContext context) {
//     final provider = Provider.of<ProviderPutAddCart>(context);
//     if (provider.myDatum == null) {
//       return const SizedBox();
//     }

//     return Row(
//       children: [
//         Container(
//           width: CustomSizes.customW(context) * .05,
//           height: CustomSizes.customH(context) * .02,
//           decoration: BoxDecoration(
//             color: provider.myDatum!.data.items[widget.index].quantity == 0
//                 ? Colors.grey
//                 : PrimaryColor().primeryColor,
//             borderRadius: BorderRadius.circular(3),
//           ),
//           child: Center(
//             child: IconButton(
//               iconSize: 15,
//               padding: EdgeInsets.zero,
//               onPressed: provider.myDatum!.data.items[widget.index].quantity > 0
//                   ? () {
//                       setState(() {
//                         provider.myDatum!.data.items[widget.index].quantity - 1;
//                       });
//                     }
//                   : null,
//               icon: Icon(Icons.remove, color: PrimaryColor().secondaryColor),
//             ),
//           ),
//         ),
//         SizedBox(width: CustomSizes.customW(context) * .02),

//         Text('${provider.myDatum!.data.items[widget.index].quantity}'),
//         SizedBox(width: CustomSizes.customW(context) * .02),
//         Container(
//           width: CustomSizes.customW(context) * .05,
//           height: CustomSizes.customH(context) * .02,
//           decoration: BoxDecoration(
//             color: PrimaryColor().primeryColor,
//             borderRadius: BorderRadius.circular(3),
//           ),
//           child: Center(
//             child: IconButton(
//               padding: EdgeInsets.zero,
//               onPressed: () {
//                 setState(() {
//                   provider.myDatum!.data.items[widget.index].quantity + 1;
//                 });
//               },
//               icon: Icon(
//                 Icons.add,
//                 color: PrimaryColor().secondaryColor,
//                 size: 15,
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }
class CustomPlusMinusIcon extends StatelessWidget {
  const CustomPlusMinusIcon({super.key, required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    print("BUILD PLUS MINUS");
    final cartProvider = Provider.of<ProviderShoppingCartComplete>(context);

    final putProvider = Provider.of<ProviderPutAddCart>(context, listen: false);

    if (cartProvider.myDatum == null) {
      return const SizedBox();
    }

    final item = cartProvider.myDatum!.data.items[index];

    return Row(
      children: [
        Container(
          width: CustomSizes.customW(context) * .05,
          height: CustomSizes.customH(context) * .02,
          decoration: BoxDecoration(
            color: item.quantity == 0
                ? Colors.grey
                : PrimaryColor().primeryColor,
            borderRadius: BorderRadius.circular(3),
          ),
          child: IconButton(
            padding: EdgeInsets.zero,
            iconSize: 15,
            onPressed: item.quantity > 0
                ? () async {
                    await putProvider.patchData(
                      context,
                      item.productId,
                      item.quantity - 1,
                    );

                    await cartProvider.getResponse();
                  }
                : null,
            icon: Icon(Icons.remove, color: PrimaryColor().secondaryColor),
          ),
        ),

        SizedBox(width: CustomSizes.customW(context) * .02),

        Text('${item.quantity}'),

        SizedBox(width: CustomSizes.customW(context) * .02),

        Container(
          width: CustomSizes.customW(context) * .05,
          height: CustomSizes.customH(context) * .02,
          decoration: BoxDecoration(
            color: PrimaryColor().primeryColor,
            borderRadius: BorderRadius.circular(3),
          ),
          child: IconButton(
            padding: EdgeInsets.zero,
            iconSize: 15,
            onPressed: () async {
              await putProvider.patchData(
                context,
                item.productId,
                item.quantity + 1,
              );

              await cartProvider.getResponse();
            },
            icon: Icon(Icons.add, color: PrimaryColor().secondaryColor),
          ),
        ),
      ],
    );
  }
}
