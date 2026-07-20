import 'package:get/get.dart';

class Translation extends Translations {
  Map<String, String> ar;
  Map<String, String> en;
  Translation(this.ar, this.en);
  @override
  Map<String, Map<String, String>> get keys {
    return {"ar": ar, "en": en};
  }
}
