import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:hive/hive.dart';

class SpellController extends GetxController {
  var isLoading = true.obs;
  var spellList = [].obs;
  var favoriteSpells = [].obs;
  final box = Hive.box('favorite_spells');

  @override
  void onInit() {
    fetchSpells();
    loadFavorites();
    super.onInit();
  }

  void fetchSpells() async {
    try {
      isLoading(true);
      var response = await http.get(
        Uri.parse('https://potterapi-fedeperin.vercel.app/en/spells'),
      );
      if (response.statusCode == 200) {
        spellList.value = json.decode(response.body);
      }
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading(false);
    }
  }

  void loadFavorites() {
    favoriteSpells.value = box.values.toList();
  }

  void toggleFavorite(dynamic spell) {
    String spellName = spell['spell'];
    if (box.containsKey(spellName)) {
      box.delete(spellName);
    } else {
      box.put(spellName, spell);
    }
    loadFavorites();
  }

  bool isFavorite(String spellName) {
    return favoriteSpells.any((s) => s['spell'] == spellName);
  }

  void removeFavorite(dynamic spell) {
    String spellName = spell['spell'];
    box.delete(spellName);
    loadFavorites();
  }
}
