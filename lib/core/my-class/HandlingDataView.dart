import 'package:flutter/material.dart';
import 'package:travel/core/my-class/statusrequest.dart';

class Handlingdataview extends StatelessWidget {
  final StatusRequest statusRequest;
  final Widget widgets;
  const Handlingdataview({
    super.key,
    required this.statusRequest,
    required this.widgets,
  });

  @override
  Widget build(BuildContext context) {
    return statusRequest == StatusRequest.loading
        ? const Center(child: CircularProgressIndicator())
        // : statusRequest == StatusRequest.offlineFailure
        //     ? Center(child: Lottie.asset("assist/lottie/offline.json"))
        //     : statusRequest == StatusRequest.failure ||
        //             statusRequest == StatusRequest.serverFailure
        //         ? Center(
        //             child: Lottie.asset("assist/lottie/server_failure.json"))
        : widgets;
  }
}
