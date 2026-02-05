import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:travel/controller/travelercontroller.dart';
import 'package:travel/core/constant/appcolors.dart';
import 'package:travel/core/my_function/validinput.dart';
import 'package:travel/view/widgets/shared/customTextfield.dart';

class Addtravelers extends StatelessWidget {
  final String action;
  const Addtravelers({super.key, required this.action});

  @override
  Widget build(BuildContext context) {
    Travelercontroller travelercontroller = Get.find();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Appcolors.background,
        title: Text(
          action == "add" ? "اضافة مسافر جديد" : "تعديل مسافر",
          style: const TextStyle(color: Colors.white),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notification_add, color: Colors.white),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          // crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Form(
              key: travelercontroller.formAddtravel,
              child: Column(
                children: [
                  CustomTextfild(
                    validate: (val) {
                      return validinput(val!, 0, 100);
                    },
                    hintext: 'الاسم بالكامل',
                    controller: travelercontroller.nameController,
                    obscureText: false,
                    prefixIcon: false,
                  ),
                  const SizedBox(height: 10),
                  CustomTextfild(
                    validate: (val) {
                      return validinput(val!, 4, 10);
                    },
                    hintext: 'تاريخ الميلاد',
                    controller: travelercontroller.dobController,
                    obscureText: false,
                    prefixIcon: false,
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          items: ['ذكر', 'أنثى']
                              .map(
                                (gender) => DropdownMenuItem(
                                  value: gender,
                                  child: Text(gender),
                                ),
                              )
                              .toList(),
                          onChanged: (value) {
                            travelercontroller.selectedGender = value;
                          },
                          decoration: InputDecoration(
                            labelText: 'اختر الجنس',
                            fillColor: const Color.fromARGB(255, 233, 234, 237),
                            filled: true,
                            border: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          items: ['يمني', 'سعودي']
                              .map(
                                (nationality) => DropdownMenuItem(
                                  value: nationality,
                                  child: Text(nationality),
                                ),
                              )
                              .toList(),
                          onChanged: (value) {
                            travelercontroller.selectedNationality = value;
                          },
                          decoration: InputDecoration(
                            fillColor: const Color.fromARGB(255, 233, 234, 237),
                            filled: true,
                            border: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            labelText: 'اختر الجنسية',
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  CustomTextfild(
                    validate: (val) {
                      return validinput(val!, 9, 15);
                    },
                    hintext: 'رقم الجواز',
                    controller: travelercontroller.passportNumberController,
                    obscureText: false,
                    prefixIcon: false,
                  ),
                  const SizedBox(height: 10),
                  CustomTextfild(
                    validate: (val) {
                      return validinput(val!, 9, 14);
                    },
                    hintext: 'رقم الجوال',
                    controller: travelercontroller.phoneNumberController,
                    obscureText: false,
                    prefixIcon: false,
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      ElevatedButton.icon(
                        onPressed: () {
                          travelercontroller.choseimage();
                        },
                        icon: const Icon(Icons.upload),
                        label: const Text('ارفع الصورة'),
                      ),
                      const Spacer(),
                      GetBuilder<Travelercontroller>(
                        builder: (controller) => Container(
                          child: action == "edit"
                              ? Image.file(
                                  travelercontroller.passportImage!,
                                  width: 70,
                                  height: 70,
                                  fit: BoxFit.fill,
                                )
                              : travelercontroller.passportImage == null
                              ? const Text("صورة الجواز")
                              : Image.file(
                                  travelercontroller.passportImage!,
                                  width: 70,
                                  height: 70,
                                  fit: BoxFit.fill,
                                ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Spacer(),
            action == "add"
                ? ElevatedButton(
                    onPressed: () {
                      travelercontroller.addTravelersData();
                      Get.back();
                    },
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: const Text('حفظ المسافر'),
                  )
                : ElevatedButton(
                    onPressed: () {
                      travelercontroller.uppdateTravelers(
                        travelercontroller.travelerModel!.id!,
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: const Text('تعديل مسافر'),
                  ),
          ],
        ),
      ),
    );
  }
}
