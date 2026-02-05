import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:travel/core/constant/linksapi.dart';
import 'package:travel/core/constant/routes.dart';
import 'package:travel/core/my-class/statusrequest.dart';
import 'package:travel/core/my_function/handledata.dart';
import 'package:travel/data/remote/controlData.dart';

class Signupcontroller extends GetxController {
  TextEditingController username = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController confirmpassword = TextEditingController();

  GlobalKey<FormState> formstate = GlobalKey<FormState>();
  StatusRequest? statusRequest;
  Controldata controldata = Controldata();

  goToLogin() {
    Get.offNamed(Routes.Login);
  }

  signUp() async {
    FormState? formdata = formstate.currentState;
    if (formdata!.validate()) {
      statusRequest = StatusRequest.loading;
      update();
      Map<String, dynamic> data = {
        "username": username.text,
        "email": email.text,
        "password": password.text,
        "confirmPassword": confirmpassword.text,
      };
      var response = await controldata.addData(apiAppSignUp, data);
      statusRequest = handlingData(response);
      if (statusRequest == StatusRequest.success) {
        goToLogin();
      }
      update();
    }
  }
}
