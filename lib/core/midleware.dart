import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:travel/core/constant/routes.dart';
import 'package:travel/core/serveces.dart';

class Authmiddleware extends GetMiddleware {
  setteng contrller = Get.find();
  @override
  RouteSettings? redirect(String? s) {
    if (contrller.shared.getString("rule") == "user") {
      return null;
      // return const RouteSettings(name: Routes.Reservation);
    }
    // if (contrller.shared.getString("rule") == "admin") {
    //   return const RouteSettings(name: Routes.AddTravel);
    // }
    return const RouteSettings(name: Routes.Login);
  }
}