import 'package:flutter/material.dart';
import 'package:travel/controller/homecontroller.dart';

class CardTravelDetails extends StatelessWidget {
  const CardTravelDetails({super.key, required this.homeController});

  final HomeController homeController;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          child: Column(
            children: [
              Text(
                "تفاصيل الرحلة",
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("اسم الشركه"),
                  Text(homeController.travelsModelBooking.companyName!),
                ],
              ),
              const Divider(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("تأريخ الرحلة"),
                  Text(homeController.travelsModelBooking.date!),
                ],
              ),
              const Divider(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("من منطقة"),
                  Text(homeController.travelsModelBooking.travelFrom!),
                ],
              ),
              const Divider(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("الى منطقة"),
                  Text(homeController.travelsModelBooking.travelTo!),
                ],
              ),
              const Divider(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("موعد الحضور"),
                  Text(homeController.travelsModelBooking.timeAtten!),
                ],
              ),
              const Divider(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("موعد الإنطلاق"),
                  Text(homeController.travelsModelBooking.time!),
                ],
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
