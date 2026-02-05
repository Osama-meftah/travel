// import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:travel/controller/reservationcontroller.dart';
import 'package:travel/core/constant/appcolors.dart';
import 'package:travel/core/constant/routes.dart';
import 'package:travel/core/serveces.dart';

class Settings extends StatelessWidget {
  const Settings({super.key});
  @override
  Widget build(BuildContext context) {
    // Logincontoller logincontoller = Get.find();
    Reservationcontroller reservationcontroller = Get.put(
      Reservationcontroller(),
    );
    setteng controller = Get.find();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Appcolors.background,
        title: const Text("الإعدادت", style: TextStyle(color: Colors.white)),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: [
                const CardSetting(
                  icon: Icons.settings,
                  title: "تعديل الصفحة الشخصية",
                ),
                const CardSetting(icon: Icons.favorite, title: "المفضلة"),
                const CardSetting(
                  icon: Icons.directions_bus,
                  title: "محطات الوصول",
                ),
                const CardSetting(
                  icon: Icons.help_outline,
                  title: "شرح استخدام التطبيق",
                ),
                const CardSetting(
                  icon: Icons.support_agent,
                  title: "المساعدة والدعم",
                ),
                CardSetting(
                  icon: Icons.info_outline,
                  title: "عن التطبيق",
                  onTap: () {
                    print(controller.shared.get("userId"));
                  },
                ),
                CardSetting(
                  icon: Icons.logout,
                  title: "تسجيل الخروج",
                  onTap: () {
                    controller.shared.clear();
                    Get.toNamed(Routes.Login);
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Column(
            children: [
              Text("Version : 1.5.8", style: TextStyle(color: Colors.grey)),
              SizedBox(height: 20),
            ],
          ),
        ],
      ),
    );
  }
}

class CardSetting extends StatelessWidget {
  final IconData icon;
  final String title;
  final Function()? onTap;
  const CardSetting({
    super.key,
    required this.icon,
    required this.title,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      trailing: const Icon(Icons.navigate_next_sharp, color: Colors.grey),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.black),
          const SizedBox(width: 10),
          Text(title),
        ],
      ),
      onTap: onTap,
    );
  }
}
