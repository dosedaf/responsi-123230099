import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileController extends GetxController {
  var username = ''.obs;
  var selectedHouse = ''.obs;

  @override
  void onInit() {
    loadProfileData();
    super.onInit();
  }

  void loadProfileData() async {
    final prefs = await SharedPreferences.getInstance();
    username.value = prefs.getString('username') ?? 'User';
    selectedHouse.value =
        prefs.getString('selectedHouse') ?? 'Belum memilih house';
  }
}
