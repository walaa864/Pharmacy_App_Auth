import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:pharmacy_application/helper/sizes.dart';
import 'package:pharmacy_application/ui/add_adress/model_provider_get/provider_get_address.dart';
import 'package:pharmacy_application/ui/cart/provider_shopping_cart_complete.dart';
import 'package:pharmacy_application/ui/colors/primary_color.dart';
import 'package:dotted_line/dotted_line.dart';
import 'package:provider/provider.dart';

class Orders extends StatelessWidget {
  const Orders({super.key});

  @override
  Widget build(BuildContext context) {
    final getAddAddressProvider = Provider.of<ProviderGetAddress>(context);
    final provider = Provider.of<ProviderShoppingCartComplete>(context);
    final addresses = getAddAddressProvider.myDatum?.data ?? [];

    final defaultAddress = addresses.isNotEmpty
        ? addresses.firstWhere(
            (e) => e.isDefault,
            orElse: () => addresses.first,
          )
        : null;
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
          'Orders'.tr,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: PrimaryColor().secondaryColor,
          ),
        ),
        centerTitle: true,
      ),
      body: DefaultTabController(
        length: 2,
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                vertical: CustomSizes.customH(context) * .05,
                horizontal: CustomSizes.customW(context) * 0.15,
              ),

              child: Container(
                height: CustomSizes.customH(context) * .08,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Color(0xffEDEDED),
                ),
                child: TabBar(
                  dividerColor: Colors.transparent,
                  indicatorPadding: EdgeInsets.symmetric(
                    horizontal: CustomSizes.customW(context) * 0.02,
                    vertical: CustomSizes.customW(context) * 0.01,
                  ),
                  indicatorSize: TabBarIndicatorSize.tab,
                  indicator: BoxDecoration(
                    boxShadow: kElevationToShadow[2],
                    borderRadius: BorderRadius.circular(10),
                    color: Color(0xffFFFFFF),
                  ),
                  unselectedLabelColor: Color(0xff0A1624),
                  labelColor: Color(0xff22B935),
                  tabs: [
                    Tab(
                      child: Text(
                        'Active'.tr,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                    Tab(
                      child: Text(
                        'History'.tr,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [
                  Padding(
                    padding: EdgeInsets.only(
                      right: CustomSizes.customW(context) * .05,
                      left: CustomSizes.customW(context) * .05,
                      top: CustomSizes.customH(context) * .001,
                      bottom: CustomSizes.customH(context) * .45,
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Color(0xff888787)),
                      ),
                      child: Stack(
                        children: [
                          Positioned(
                            top: CustomSizes.customH(context) * 0.05,
                            left: CustomSizes.customW(context) * 0.074,

                            child: DottedLine(
                              direction: Axis.vertical,
                              alignment: WrapAlignment.start,
                              lineLength: 100,
                              lineThickness: 1.0,
                              dashLength: 4.0,
                              dashColor: Color(0xffCECDCEF5),

                              dashRadius: 0.0,
                              dashGapLength: 4.0,
                              dashGapColor: Colors.transparent,
                            ),
                          ),
                          Column(
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal:
                                          CustomSizes.customW(context) * 0.02,
                                      vertical:
                                          CustomSizes.customH(context) * 0.03,
                                    ),
                                    child: Stack(
                                      children: [
                                        Container(
                                          width:
                                              CustomSizes.customW(context) *
                                              0.11,
                                          height:
                                              CustomSizes.customH(context) *
                                              0.052,
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(
                                              100,
                                            ),
                                            border: Border.all(
                                              color: Color(0xff888787),
                                            ),
                                          ),
                                        ),
                                        Positioned(
                                          top:
                                              CustomSizes.customH(context) *
                                              0.01,
                                          right:
                                              CustomSizes.customW(context) *
                                              0.02,

                                          child: Container(
                                            child: Icon(
                                              Icons.arrow_circle_down,
                                              size: 15,
                                              color: Colors.white,
                                            ),
                                            width:
                                                CustomSizes.customW(context) *
                                                0.07,
                                            height:
                                                CustomSizes.customH(context) *
                                                0.033,
                                            decoration: BoxDecoration(
                                              color: Colors.green,
                                              borderRadius:
                                                  BorderRadius.circular(50),
                                              border: Border.all(
                                                color: Color(0xff888787),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      vertical:
                                          CustomSizes.customH(context) * 0.03,
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          '344 Elm Street, Springfield',
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w400,
                                            color: Color(0xff484849),
                                          ),
                                        ),
                                        Text(
                                          'Pickup point'.tr,
                                          style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w400,
                                            color: Color(0xff888787),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal:
                                          CustomSizes.customW(context) * 0.035,
                                      vertical:
                                          CustomSizes.customH(context) * 0.03,
                                    ),
                                    child: Column(
                                      children: [
                                        Text(
                                          'Payment'.tr,
                                          style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w400,
                                            color: Color(0xff888787),
                                          ),
                                        ),
                                        Container(
                                          child: Center(
                                            child: Text(
                                              provider.myDatum == null
                                                  ? "0 EL"
                                                  : "${provider.myDatum!.data.summary.total} EL",
                                              style: TextStyle(
                                                fontSize: 10,
                                                fontWeight: FontWeight.w400,
                                                color: Color(0xff22B935),
                                              ),
                                            ),
                                          ),
                                          width:
                                              CustomSizes.customW(context) *
                                              0.12,
                                          height:
                                              CustomSizes.customH(context) *
                                              0.03,
                                          decoration: BoxDecoration(
                                            color: Color(0xff22B93526),
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),

                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal:
                                          CustomSizes.customW(context) * 0.02,
                                      vertical:
                                          CustomSizes.customH(context) * 0.03,
                                    ),
                                    child: Container(
                                      child: Icon(
                                        Icons.location_on,
                                        size: 25,
                                        color: Color(0xff575C62),
                                      ),
                                      width:
                                          CustomSizes.customW(context) * 0.11,
                                      height:
                                          CustomSizes.customH(context) * 0.052,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(
                                          100,
                                        ),
                                        border: Border.all(
                                          color: Color(0xff888787),
                                        ),
                                      ),
                                    ),
                                  ),

                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      vertical:
                                          CustomSizes.customH(context) * 0.03,
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          defaultAddress == null
                                              ? ''
                                              : '${defaultAddress.streetName}, ${defaultAddress.area}',

                                          style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w400,
                                            color: Color(0xff484849),
                                          ),
                                        ),
                                        Text(
                                          defaultAddress?.name ?? '',

                                          style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w400,
                                            color: Color(0xff888787),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: CustomSizes.customW(context) * 0.05,
                          vertical: CustomSizes.customW(context) * 0.05,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'History points'.tr,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: Color(0xff888787),
                              ),
                            ),
                            Text(
                              '“ 3 ${'Results'.tr} “',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: Colors.black54,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          right: CustomSizes.customW(context) * .05,
                          left: CustomSizes.customW(context) * .05,
                          top: CustomSizes.customH(context) * .001,
                          bottom: CustomSizes.customH(context) * .45,
                        ),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Color(0xff888787)),
                          ),
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: CustomSizes.customW(context) * .06,
                              vertical: CustomSizes.customH(context) * .02,
                            ),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Today ,04:00 PM',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                        color: Color(0xff000000),
                                      ),
                                    ),
                                    Text(
                                      '#1223344',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                        color: Color(0xff888787),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: CustomSizes.customH(context) * .02,
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      '${'Payment'.tr} #12344',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                        color: Color(0xff000000),
                                      ),
                                    ),
                                    SizedBox(
                                      width: CustomSizes.customW(context) * .15,
                                    ),
                                    Icon(
                                      Icons.monetization_on,
                                      color: Color(0xffF49215),
                                    ),
                                    SizedBox(
                                      width: CustomSizes.customW(context) * .08,
                                    ),
                                    Icon(
                                      Icons.remove,
                                      color: Color(0xffC8230D),
                                      size: 15,
                                    ),
                                    Text(
                                      '100',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                        color: Color(0xffC8230D),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
