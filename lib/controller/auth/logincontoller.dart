import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:travel/core/constant/linksapi.dart';
import 'package:travel/core/constant/routes.dart';
import 'package:travel/core/my-class/statusrequest.dart';
import 'package:travel/core/my_function/handledata.dart';
import 'package:travel/core/serveces.dart';
import 'package:travel/data/remote/controlData.dart';

class Logincontoller extends GetxController {
  late TextEditingController username = TextEditingController();
  late TextEditingController passowrd = TextEditingController();
  GlobalKey<FormState> formstate = GlobalKey<FormState>();
  late StatusRequest statusRequestlogin;
  late StatusRequest statusRequestUser;

  Controldata controldata = Controldata();
  setteng controllersetting = Get.find();
  bool load = false;

  goToSignUp() {
    Get.offNamed(Routes.SignUp);
  }

  login() async {
    var formdata = formstate.currentState;
    if (formdata!.validate()) {
      statusRequestlogin = StatusRequest.loading;
      load = true;
      update();
      var response = await controldata.addData(apiAppLogin, {
        "username": username.text,
        "password": passowrd.text,
      });
      statusRequestlogin = handlingData(response);
      if (StatusRequest.success == statusRequestlogin &&
          response.containsKey("access")) {
        // print(response['access']);
        // controllersetting.shared.setString("accessToken", response['access']);
        // print(controllersetting.shared.getString("accessToken"));
        print("===========================");
        var res = await controldata.getDataAuthentecation(
          apiAppGetUser,
          response['access'],
        );
        statusRequestUser = handlingData(res);
        if (statusRequestUser == StatusRequest.success) {
          controllersetting.shared.setString("rule", "user");
          controllersetting.shared.setString("username", username.text);
          controllersetting.shared.setInt("userId", res['pk']);
          Get.offNamed(Routes.Home);
        }
      } else {
        load = false;
        update();
      }
    }
  }
}
