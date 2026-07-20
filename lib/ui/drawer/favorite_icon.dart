import 'package:flutter/material.dart';
import 'package:pharmacy_application/helper/sizes.dart';
import 'package:pharmacy_application/ui/bottom_navigation_bar/favourites/provider_favourite.dart';
import 'package:pharmacy_application/ui/drawer/model_provider_favourites/provider_post_favourite.dart';
import 'package:provider/provider.dart';

class FavoriteIcon extends StatefulWidget {
  const FavoriteIcon({
    super.key,
    required this.productId,
    required this.isFavourite,
  });

  final int productId;
  final bool isFavourite;

  @override
  State<FavoriteIcon> createState() => _FavoriteIconState();
}

class _FavoriteIconState extends State<FavoriteIcon> {
  late bool favoriteClicked;

  @override
  void initState() {
    super.initState();
    favoriteClicked = widget.isFavourite;
  }

  @override
  Widget build(BuildContext context) {
    final favouriteProvider = Provider.of<ProviderPostFavourite>(
      context,
      listen: false,
    );

    return Positioned(
      top: CustomSizes.customH(context) * .01,
      right: CustomSizes.customW(context) * .01,

      child: InkWell(
        onTap: () async {
          await favouriteProvider.postData(context, widget.productId);

          await Provider.of<ProviderFavourite>(
            context,
            listen: false,
          ).getResponse();

          setState(() {
            favoriteClicked = !favoriteClicked;
          });
        },

        child: Icon(
          favoriteClicked ? Icons.favorite : Icons.favorite_border,

          color: favoriteClicked ? Colors.red : Colors.grey,
        ),
      ),
    );
  }
}
