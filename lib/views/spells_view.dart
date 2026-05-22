import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/spell_controller.dart';
import 'favorite_spells_view.dart';

class SpellsView extends StatelessWidget {
  const SpellsView({super.key});

  @override
  Widget build(BuildContext context) {
    final SpellController spellController = Get.put(SpellController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Harry Potter Spells Gallery'),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () => Get.to(() => const FavoriteSpellsView()),
          ),
        ],
      ),
      body: Obx(() {
        if (spellController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        return ListView.builder(
          itemCount: spellController.spellList.length,
          itemBuilder: (context, index) {
            var spell = spellController.spellList[index];
            String spellName = spell['spell'] ?? '';

            return Obx(() {
              bool isFav = spellController.isFavorite(spellName);
              return ListTile(
                leading: const Icon(Icons.book),
                title: Text(
                  spellName,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(spell['use'] ?? ''),
                trailing: IconButton(
                  icon: Icon(
                    isFav ? Icons.favorite : Icons.favorite_border,
                    color: isFav ? Colors.red : null,
                  ),
                  onPressed: () => spellController.toggleFavorite(spell),
                ),
              );
            });
          },
        );
      }),
    );
  }
}
