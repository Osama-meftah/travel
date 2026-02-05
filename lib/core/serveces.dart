import 'package:get/get.dart';
// import 'package:hive/hive.dart';
// import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class setteng extends GetxService {
  late SharedPreferences shared;
  Future<setteng> init() async {
    shared = await SharedPreferences.getInstance();
    return this;
  }
}
