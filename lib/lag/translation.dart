import 'package:get/get.dart';
import 'en.dart';
import 'si.dart';
import 'ta.dart';

class AppTranslation extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        'en': en,
        'si': si,
        'ta': ta,
      };
}
