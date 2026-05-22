import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/house_controller.dart';

class HousesView extends StatelessWidget {
  const HousesView({super.key});

  @override
  Widget build(BuildContext context) {
    final HouseController houseController = Get.put(HouseController());

    return Scaffold(
      appBar: AppBar(title: const Text('Harry Potter Houses')),
      body: Obx(() {
        if (houseController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        return ListView.builder(
          itemCount: houseController.houseList.length,
          itemBuilder: (context, index) {
            var house = houseController.houseList[index];
            String houseName = house['house'] ?? '';

            return Obx(() {
              bool isSelected =
                  houseController.selectedHouse.value == houseName;
              return ListTile(
                leading: Text(
                  house['emoji'] ?? '',
                  style: const TextStyle(fontSize: 24),
                ),
                title: Text(
                  houseName,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text('Founder: ${house['founder'] ?? ''}'),
                trailing: isSelected
                    ? const Icon(Icons.check_box, color: Colors.green)
                    : const Icon(Icons.check_box_outline_blank),
                onTap: () => houseController.selectHouse(houseName),
              );
            });
          },
        );
      }),
    );
  }
}
