// import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:pharmacy_application/model/dio_packege.dart';
import 'package:pharmacy_application/model/model_ads.dart';
import 'package:pharmacy_application/ui/colors/primary_color.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class CustomCarouselSlider extends StatefulWidget {
  const CustomCarouselSlider({super.key});

  @override
  State<CustomCarouselSlider> createState() => _CarouselSliderState();
}

class _CarouselSliderState extends State<CustomCarouselSlider> {
  int activeIndex = 0;
  bool loader = false;
  bool error = false;
  BannerResponse? myBannerResponse;

  @override
  void initState() {
    super.initState();
    getResponse();
  }

  Future<void> getResponse() async {
    try {
      setState(() {
        loader = true;
        error = false;
      });

      final response = await dio().get('ads');

      if (response.statusCode == 200) {
        myBannerResponse = BannerResponse.fromJson(response.data);
      } else {
        error = true;
      }
    } catch (e) {
      error = true;
    } finally {
      setState(() {
        loader = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (loader) {
      return const Center(child: CircularProgressIndicator());
    }

    if (error || myBannerResponse == null) {
      return const Text('error');
    }

    final ads = myBannerResponse?.data ?? [];

    if (ads.isEmpty) {
      return const Text('No Ads');
    }

    return Column(
      children: [
        CarouselSlider(
          items: ads.map((item) {
            return Padding(
              padding: const EdgeInsets.only(
                top: 20,
                bottom: 10,
                right: 20,
                left: 20,
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(9),
                child: Image.network(
                  item.image ?? '',
                  fit: BoxFit.cover,
                  width: double.infinity,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.image_not_supported_rounded),
                ),
              ),
            );
          }).toList(),
          options: CarouselOptions(
            onPageChanged: (index, reason) {
              setState(() {
                activeIndex = index;
              });
            },
            height: 200,
            viewportFraction: 1.0,
            autoPlay: true,
            autoPlayInterval: const Duration(seconds: 3),
            autoPlayAnimationDuration: const Duration(milliseconds: 800),
            autoPlayCurve: Curves.fastOutSlowIn,
          ),
        ),

        const SizedBox(height: 10),

        AnimatedSmoothIndicator(
          activeIndex: activeIndex,
          count: ads.length,
          effect: WormEffect(
            dotWidth: 10,
            dotHeight: 10,
            activeDotColor: PrimaryColor().primeryColor,
          ),
        ),
      ],
    );
  }
}
