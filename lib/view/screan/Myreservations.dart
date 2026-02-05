import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:travel/controller/reservationcontroller.dart';
import 'package:travel/core/constant/appcolors.dart';
import 'package:travel/core/my-class/HandlingDataView.dart';
import 'package:travel/view/widgets/myReservations/CardReservation.dart';

class MyReservations extends StatelessWidget {
  const MyReservations({super.key});

  @override
  Widget build(BuildContext context) {
    Reservationcontroller reservationcontroller = Get.put(
      Reservationcontroller(),
    );
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Appcolors.background,
        title: const Text(
          "قائمة الحجوزات",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: GetBuilder<Reservationcontroller>(
        builder: (controller) => Handlingdataview(
          statusRequest: reservationcontroller.statusRequestBookingApp,
          widgets: Container(
            padding: const EdgeInsets.all(10),
            child: ListView.builder(
              // physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: reservationcontroller.bookingApp.length,
              itemBuilder: (context, index) {
                // homeController.travelsModel = homeController.travels[index];
                return CardBooking(
                  bookingModel: reservationcontroller.bookingApp[index],
                  reservationcontroller: reservationcontroller,
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
