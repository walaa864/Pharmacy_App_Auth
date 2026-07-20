import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:pharmacy_application/helper/sizes.dart';
import 'package:pharmacy_application/ui/colors/primary_color.dart';
import 'package:pharmacy_application/ui/drawer/favorite_icon.dart';
import 'package:pharmacy_application/ui/bottom_navigation_bar/favourites/provider_favourite.dart';
import 'package:provider/provider.dart';

class Favorites extends StatefulWidget {
  const Favorites({super.key});

  @override
  State<Favorites> createState() => _FavoritesState();
}

class _FavoritesState extends State<Favorites> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      Provider.of<ProviderFavourite>(context, listen: false).getResponse();
    });
  }

  @override
  Widget build(BuildContext context) {
    final favouriteProvider = Provider.of<ProviderFavourite>(context);

    if (favouriteProvider.loader) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (favouriteProvider.error) {
      return const Scaffold(body: Center(child: Text("Something went wrong")));
    }

    if (favouriteProvider.myDatum == null ||
        favouriteProvider.myDatum!.data.isEmpty) {
      return const Scaffold(body: Center(child: Text("No favourite products")));
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: PrimaryColor().primeryColor,

        title: Text(
          "Favorites".tr,
          style: TextStyle(
            color: PrimaryColor().secondaryColor,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),

        centerTitle: true,
      ),

      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: CustomSizes.customW(context) * .05,
          vertical: CustomSizes.customH(context) * .02,
        ),

        child: GridView.builder(
          itemCount: favouriteProvider.myDatum!.data.length,

          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: .64,
          ),

          itemBuilder: (context, index) {
            final product = favouriteProvider.myDatum!.data[index];

            return Card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Stack(
                    children: [
                      Image.network(
                        product.image,

                        height: 170,
                        width: double.infinity,
                        fit: BoxFit.cover,

                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(Icons.image_not_supported);
                        },
                      ),

                      FavoriteIcon(productId: product.id, isFavourite: true),
                    ],
                  ),

                  Padding(
                    padding: const EdgeInsets.all(5),

                    child: Text(
                      product.name,

                      maxLines: 1,

                      overflow: TextOverflow.ellipsis,

                      style: const TextStyle(fontSize: 12),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(5),

                    child: Text(
                      product.offerPrice ?? product.price,

                      style: TextStyle(color: PrimaryColor().primeryColor),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
