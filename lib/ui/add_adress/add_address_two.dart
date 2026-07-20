import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:pharmacy_application/helper/sizes.dart';
import 'package:pharmacy_application/ui/add_adress/buttons.dart';
import 'package:pharmacy_application/ui/add_adress/custom_card_adderss.dart';
import 'package:pharmacy_application/ui/add_adress/model_provider_add_address/provider_post_add_address.dart';
import 'package:pharmacy_application/ui/add_adress/model_provider_add_address/provider_put_asdefault.dart';
import 'package:pharmacy_application/ui/add_adress/model_provider_get/provider_get_address.dart';
import 'package:pharmacy_application/ui/add_adress/provider_delete/provider_delete_add_address.dart';
import 'package:pharmacy_application/ui/cart/provider_delete.dart';
import 'package:pharmacy_application/ui/colors/primary_color.dart';
import 'package:pharmacy_application/ui/add_adress/custom_check_box.dart';
import 'package:provider/provider.dart';

class AddAddressTwo extends StatelessWidget {
  const AddAddressTwo({super.key});

  @override
  Widget build(BuildContext context) {
    final addAddressProvider = Provider.of<ProviderPostAddAddress>(context);
    final getAddressProvider = Provider.of<ProviderGetAddress>(context);
    final putAsDefaultProvider = Provider.of<ProviderPutAsdefault>(context);

    if (addAddressProvider.loader || getAddressProvider.loader) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (addAddressProvider.hasError || getAddressProvider.error) {
      return const Scaffold(body: Center(child: Text("Something went wrong")));
    }

    if (getAddressProvider.myDatum == null) {
      return const Scaffold(body: Center(child: Text("No address found")));
    }
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(
            size: 15,
            Icons.arrow_back_ios_new_rounded,
            color: PrimaryColor().secondaryColor,
          ),
        ),
        backgroundColor: PrimaryColor().primeryColor,
        title: Text(
          'Add Address'.tr,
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
          SizedBox(height: CustomSizes.customH(context) * 0.05),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: CustomSizes.customW(context) * 0.05,
            ),
            child: InkWell(
              onTap: () {},
              child: Container(
                height: CustomSizes.customH(context) * .07,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Color(0xff22B93526),
                ),
                child: Row(
                  children: [
                    SizedBox(width: CustomSizes.customW(context) * 0.05),
                    InkWell(
                      onTap: () {
                        Navigator.pushNamed(context, '/add_address_true');
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: PrimaryColor().primeryColor,
                            width: 1.2,
                          ),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Icon(
                          Icons.add,
                          size: 15,
                          color: PrimaryColor().primeryColor,
                        ),
                      ),
                    ),
                    SizedBox(width: CustomSizes.customW(context) * 0.03),
                    Text(
                      'Add new address'.tr,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: PrimaryColor().primeryColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(height: CustomSizes.customH(context) * 0.02),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: CustomSizes.customW(context) * 0.05,
              ),

              child: ListView.builder(
                itemCount: getAddressProvider.myDatum!.data.length,
                itemBuilder: (context, index) {
                  final address = getAddressProvider.myDatum!.data[index];

                  return Dismissible(
                    key: ValueKey(address.id),

                    direction: DismissDirection.endToStart,

                    background: Container(
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.only(right: 20),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.delete, color: Colors.white),
                    ),

                    confirmDismiss: (direction) async {
                      return await showDialog<bool>(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            title: Text("Delete Address".tr),
                            content: Text(
                              "Are you sure you want to delete this address?"
                                  .tr,
                            ),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.pop(context, false);
                                },
                                child: Text("Cancel".tr),
                              ),
                              TextButton(
                                onPressed: () {
                                  Navigator.pop(context, true);
                                },
                                child: const Text("Delete"),
                              ),
                            ],
                          );
                        },
                      );
                    },

                    onDismissed: (direction) async {
                      final deleteProvider =
                          Provider.of<ProviderDeleteAddAddress>(
                            context,
                            listen: false,
                          );

                      await deleteProvider.deleteData(address.id);

                      if (!deleteProvider.hasError) {
                        await getAddressProvider.getResponse();
                      }
                    },

                    child: CustomCardAdderss(
                      isDefault: address.isDefault,
                      id: address.id,
                      textPhone: address.phone,
                      text:
                          '${address.name},${address.area},${address.streetName},${address.buildingNo},${address.apartmentNo}',
                      behinedIconName: address.type,
                    ),
                  );
                },
              ),
            ),
          ),
          SizedBox(height: CustomSizes.customH(context) * 0.007),

          SizedBox(height: CustomSizes.customH(context) * 0.05),
        ],
      ),
    );
  }
}
