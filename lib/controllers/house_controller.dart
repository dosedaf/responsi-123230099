import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class HouseController extends GetxController {
  var isLoading = true.obs;
  var houseList = [].obs;
  var selectedHouse = ''.obs;

  @override
  void onInit() {
    fetchHouses();
    loadSelectedHouse();
    super.onInit();
  }

  void fetchHouses() async {
    try {
      isLoading(true);
      var response = await http.get(
        Uri.parse('https://potterapi-fedeperin.vercel.app/en/houses'),
      );
      if (response.statusCode == 200) {
        houseList.value = json.decode(response.body);
      }
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading(false);
    }
  }

  void loadSelectedHouse() async {
    final prefs = await SharedPreferences.getInstance();
    selectedHouse.value = prefs.getString('selectedHouse') ?? '';
  }

  void selectHouse(String houseName) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('selectedHouse', houseName);
    selectedHouse.value = houseName;
  }
}
