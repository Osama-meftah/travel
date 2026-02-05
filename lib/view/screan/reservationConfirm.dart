import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:travel/controller/homecontroller.dart';
import 'package:travel/controller/reservationcontroller.dart';
import 'package:travel/controller/travelercontroller.dart';
import 'package:travel/core/constant/appcolors.dart';
import 'package:travel/view/widgets/travelersconfirm/cardDiscountCode.dart';
import 'package:travel/view/widgets/travelersconfirm/cardTravelDetails.dart';
import 'package:travel/view/widgets/travelersconfirm/cardTravelersdata.dart';
import 'package:travel/view/widgets/travelersconfirm/paymentData.dart';
import 'package:travel/view/widgets/travelersconfirm/paymentMethods.dart';
import 'package:travel/view/widgets/travelersconfirm/ticketPrices.dart';

class Reservationconfirm extends StatelessWidget {
  const Reservationconfirm({super.key});

  @override
  Widget build(BuildContext context) {
    Travelercontroller travelercontroller = Get.find();
    HomeController homeController = Get.find();
    Reservationcontroller reservationcontroller = Get.put(
      Reservationcontroller(),
    );
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'تفاصيل الرحلة',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Appcolors.background,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CardTravelersData(travelercontroller: travelercontroller),
              const SizedBox(height: 20),
              CardTravelDetails(homeController: homeController),
              const CardDiscountCode(),
              const SizedBox(height: 20),
              PaymentMethods(reservationcontroller: reservationcontroller),
              const SizedBox(height: 20),
              const PaymentData(),
              const SizedBox(height: 20),
              TicketPrices(
                homeController: homeController,
                travelercontroller: travelercontroller,
              ),
              const SizedBox(height: 20),
              CheckboxListTile(
                title: const Text('أوافق على سياسات حجز الشركة'),
                value: true,
                onChanged: (value) {},
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  reservationcontroller.addBookingCompany(
                    homeController.travelsModel.companyName!,
                  );

                  //    showDialog(
                  //   context: context,
                  //   builder: (BuildContext context) => CustomAlert(reservationcontroller: reservationcontroller),
                  // );
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text('تأكيد الحجز'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
