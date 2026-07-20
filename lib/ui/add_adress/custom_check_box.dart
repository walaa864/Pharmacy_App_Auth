import 'package:flutter/material.dart';
import 'package:pharmacy_application/ui/add_adress/model_provider_add_address/provider_post_add_address.dart';
import 'package:pharmacy_application/ui/add_adress/model_provider_add_address/provider_put_asdefault.dart';
import 'package:pharmacy_application/ui/add_adress/model_provider_get/provider_get_address.dart';
import 'package:pharmacy_application/ui/colors/primary_color.dart';
import 'package:provider/provider.dart';

class CustomCheckBox extends StatelessWidget {
  final int addressId;
  final bool isDefault;

  const CustomCheckBox({
    super.key,
    required this.addressId,
    required this.isDefault,
  });

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProviderGetAddress>(context);
    final putAsDefaultProvider = Provider.of<ProviderPutAsdefault>(context);

    return Checkbox(
      side: BorderSide(color: Color(0xff999999)),
      activeColor: PrimaryColor().primeryColor,

      value: isDefault,

      onChanged: (value) async {
        if (value == true) {
          await putAsDefaultProvider.putData(addressId);

          if (!putAsDefaultProvider.hasError) {
            await provider.getResponse();
          }
        }
      },
    );
  }
}
