import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:travel/core/constant/linksapi.dart';
import 'package:travel/core/constant/routes.dart';
import 'package:travel/core/my-class/statusrequest.dart';
import 'package:travel/core/my_function/handledata.dart';
import 'package:travel/core/serveces.dart';
import 'package:travel/data/models/travelerModel.dart';
import 'package:travel/data/remote/controlData.dart';

class Travelercontroller extends GetxController {
  GlobalKey<FormState> formAddtravel = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController dobController = TextEditingController();
  final TextEditingController passportNumberController =
      TextEditingController();
  final TextEditingController phoneNumberController = TextEditingController();
  TravelerModel? travelerModel;
  File? passportImage;
  String? selectedGender;
  String? selectedNationality;
  List<TravelerModel> travelers = [];
  List<int> selectedTravelerIds = [];
  List<TravelerModel> selectedTravelerModels = [];

  setteng controllerSetting = Get.find();

  StatusRequest? statusRequest;
  StatusRequest? statusRequestEdit;
  StatusRequest? statusRequestDelete;

  Controldata controldata = Controldata();

  void toggleSelection(int id, TravelerModel TravelerModel) {
    if (selectedTravelerIds.contains(id) ||
        selectedTravelerModels.contains(TravelerModel)) {
      selectedTravelerIds.remove(id);
      selectedTravelerModels.remove(TravelerModel);
      // إزالة الـ ID إذا كان موجودًا
    } else {
      selectedTravelerIds.add(id);
      selectedTravelerModels.add(TravelerModel);
      // إضافة الـ ID إذا لم يكن موجودًا
    }
    update(); // تحديث واجهة المستخدم
  }

  gotoAddTraveler() {
    Get.toNamed(Routes.AddTraveler);
  }

  uppdateDataTraveler() async {
    nameController.text = travelerModel!.name;
    dobController.text = travelerModel!.dob;

    selectedGender = travelerModel!.gender;
    selectedNationality = travelerModel!.nationality;
    passportNumberController.text = "${travelerModel!.passportNumber}";
    phoneNumberController.text = "${travelerModel!.phoneNumber}";
    Uri uri = Uri.parse(travelerModel!.passportImagePath);
    String fileName = uri.pathSegments.last;
    var img = await http.get(uri);
    Directory tempDir = await getTemporaryDirectory();
    String tempPath = tempDir.path;
    final file = File('$tempPath/$fileName');
    await file.writeAsBytes(img.bodyBytes);
    passportImage = file;
  }

  goToEditTraveler() async {
    await uppdateDataTraveler();
    Get.toNamed(Routes.EditTraveleler);
  }

  uppdateTravelers(int id) async {
    final formdata = formAddtravel.currentState;
    if (formdata!.validate()) {
      if (passportImage == null) {
        Get.rawSnackbar(
          title: "اشعار",
          messageText: const Text(
            "لا يمكن ترك الصورة فارغة",
            style: TextStyle(color: Colors.white),
          ),
        );
      } else {
        Map<String, dynamic> data = {
          'name': nameController.text,
          'dob': dobController.text,
          'gender': selectedGender,
          'nationality': selectedNationality,
          'passport_number': passportNumberController.text,
          'phone_number': phoneNumberController.text,
          // 'passportImagePath': passportImage
        };
        statusRequestEdit = StatusRequest.loading;
        String api =
            "$apiAppTraveler${controllerSetting.shared.getInt("userId")}/";
        var response = await controldata.uppdateDatawithFile(
          "$api$id/",
          data,
          passportImage!,
        );
        statusRequestEdit = handlingData(response);
        print(statusRequestEdit);
        if (statusRequestEdit == StatusRequest.success) {
          TravelerModel traveler = TravelerModel.fromJson(response);
          travelers = travelers.map((element) {
            return element.id == id ? traveler : element;
          }).toList();
          Get.rawSnackbar(
            title: "اشعار",
            messageText: const Text(
              "تم تعديل البيانات",
              style: TextStyle(color: Colors.white),
            ),
          );
        }
        update();
        // Get.back();
      }
    }
  }

  Future<void> choseimage() async {
    final ImagePicker picker = ImagePicker();
    final pickerfile = await picker.pickImage(source: ImageSource.gallery);
    if (pickerfile != null) {
      passportImage = File(pickerfile.path);
      update();
    } else {
      print("not file ");
    }
  }

  addTravelersData() async {
    final formdata = formAddtravel.currentState;
    if (formdata!.validate()) {
      if (passportImage == null) {
        Get.rawSnackbar(
          title: "اشعار",
          messageText: const Text(
            "لا يمكن ترك الصورة فارغة",
            style: TextStyle(color: Colors.white),
          ),
        );
      } else {
        Map<String, dynamic> data = {
          'name': nameController.text,
          'dob': dobController.text,
          'gender': selectedGender,
          'nationality': selectedNationality,
          'passport_number': passportNumberController.text,
          'phone_number': phoneNumberController.text,
          // 'passportImagePath': passportImage
        };
        // print(data);
        statusRequest = StatusRequest.loading;
        String api =
            "$apiAppTraveler${controllerSetting.shared.getInt("userId")}/";
        var response = await controldata.addDatawithFile(
          api,
          data,
          passportImage!,
        );
        statusRequest = handlingData(response);

        if (statusRequest == StatusRequest.success &&
            response['message'] == "success") {
          TravelerModel traveler = TravelerModel.fromJson(response['data']);
          travelers.add(traveler);
          Get.rawSnackbar(
            title: "اشعار",
            messageText: const Text(
              "تم ادخال البيانات",
              style: TextStyle(color: Colors.white),
            ),
          );
          Get.back();
        } else if (response['message'] == "already_exist") {
          Get.rawSnackbar(
            title: "اشعار",
            messageText: const Text(
              "البيانات موجودة مسبقا",
              style: TextStyle(color: Colors.white),
            ),
          );
        }
        update();
      }
    }
  }

  getTravelersData() async {
    statusRequest = StatusRequest.loading;
    int userId = controllerSetting.shared.getInt("userId")!;
    String api = "$apiAppTraveler$userId/";
    var response = await controldata.getData(api);
    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.success) {
      List<TravelerModel> customers = response.map<TravelerModel>((element) {
        return TravelerModel.fromJson(element);
      }).toList();
      travelers.addAll(customers);
    }

    update();
  }

  deleteTravelersData(int id) async {
    statusRequestDelete = StatusRequest.loading;
    String api =
        "$apiAppTraveler${controllerSetting.shared.getInt("userId")}/$id/";
    var response = await controldata.deleteData(api);
    statusRequestDelete = handlingData(response);

    if (statusRequestDelete == StatusRequest.success) {
      travelers.removeWhere((element) => element.id == id);
      Get.rawSnackbar(
        title: "اشعار",
        messageText: const Text(
          "تم حذف البيانات",
          style: TextStyle(color: Colors.white),
        ),
      );
    } else if (statusRequestDelete == StatusRequest.failure) {
      Get.rawSnackbar(
        title: "اشعار",
        messageText: const Text(
          "المسافر مرتبط مرتبط بحجز لا  يمكن حذفة",
          style: TextStyle(color: Colors.white),
        ),
      );
    }
    update();
  }

  @override
  void onInit() {
    getTravelersData();
    super.onInit();
  }
}
