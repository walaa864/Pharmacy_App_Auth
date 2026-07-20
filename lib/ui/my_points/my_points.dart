import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:pharmacy_application/helper/sizes.dart';
import 'package:pharmacy_application/ui/colors/primary_color.dart';
import 'package:pharmacy_application/ui/my_points/model_provider/provider_get_my_points.dart';
import 'package:provider/provider.dart';

class MyPoints extends StatefulWidget {
  const MyPoints({super.key});

  @override
  State<MyPoints> createState() => _MyPointsState();
}

class _MyPointsState extends State<MyPoints> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      Provider.of<ProviderGetMyPoints>(context, listen: false).getResponse();
    });
  }

  @override
  Widget build(BuildContext context) {
    final MyPointsProvider = Provider.of<ProviderGetMyPoints>(context);

    if (MyPointsProvider.loader) {
      return const Center(child: CircularProgressIndicator());
    }

    if (MyPointsProvider.error) {
      return const Center(child: Text('Error loading points'));
    }

    if (MyPointsProvider.myDatum == null) {
      return const Center(child: Text('No data'));
    }
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: PrimaryColor().secondaryColor,
            size: 15,
          ),
        ),
        backgroundColor: PrimaryColor().primeryColor,
        title: Text(
          'My Points'.tr,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: PrimaryColor().secondaryColor,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          SizedBox(height: CustomSizes.customH(context) * .045),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: CustomSizes.customW(context) * .07,
            ),
            child: Container(
              child: Column(
                children: [
                  SizedBox(height: CustomSizes.customH(context) * .2),
                  Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: CustomSizes.customW(context) * 0.05,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Available Points'.tr,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w400,
                                color: Color(0xff000000),
                              ),
                            ),
                            Text(
                              '${MyPointsProvider.myDatum!.data.total} ${'points'.tr} = ${MyPointsProvider.myDatum!.data.price} ${'EL'.tr}',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: Color(0xff888787),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: CustomSizes.customW(context) * 0.15),
                      Container(
                        width: CustomSizes.customW(context) * 0.12,
                        height: CustomSizes.customH(context) * 0.05,
                        child: Center(
                          child: Text(
                            '${MyPointsProvider.myDatum!.data.total}',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: Color(0xff22B935),
                            ),
                          ),
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(color: Color(0xff999999)),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: CustomSizes.customH(context) * .01),
                  Text(
                    MyPointsProvider.myDatum?.data.expire
                            ?.toString()
                            .split(' ')
                            .first ??
                        'No expiration date'.tr,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Color(0xffC8230D),
                    ),
                  ),
                  SizedBox(height: CustomSizes.customH(context) * .015),
                ],
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Color(0xff888787)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
