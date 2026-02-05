import 'package:flutter/material.dart';
import 'package:travel/controller/reservationcontroller.dart';
import 'package:travel/core/constant/appcolors.dart';
import 'package:travel/data/models/bookingModel.dart';

class CardBooking extends StatelessWidget {
  final BookingModel bookingModel;
  final Reservationcontroller reservationcontroller;
  const CardBooking({
    super.key,
    required this.reservationcontroller,
    required this.bookingModel,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
      elevation: 5,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Header Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Image(
                  height: 60,
                  width: 60,
                  fit: BoxFit.fill,
                  image: AssetImage("assets/images/albaraka.png"),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        softWrap: true,
                        ' باصات ${bookingModel.companyName} للنقل الدولي',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.red,
                        ),
                      ),
                      Text(
                        bookingModel.date!,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            // Time and City Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Text(
                      'موعد الحضور',
                      style: TextStyle(fontSize: 14, color: Colors.black),
                    ),
                    Text(
                      bookingModel.timePresence!,
                      style: const TextStyle(fontSize: 18, color: Colors.blue),
                    ),
                    const Text(
                      'من مدينة',
                      style: TextStyle(fontSize: 14, color: Colors.black),
                    ),
                    Text(
                      bookingModel.travelFrom!,
                      style: const TextStyle(fontSize: 16, color: Colors.red),
                    ),
                  ],
                ),
                const Icon(Icons.navigate_next_sharp, size: 40),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Text(
                      'موعد الانطلاق',
                      style: TextStyle(fontSize: 14, color: Colors.black),
                    ),
                    Text(
                      bookingModel.time!,
                      style: const TextStyle(fontSize: 18, color: Colors.blue),
                    ),
                    const Text(
                      'الى مدينة',
                      style: TextStyle(fontSize: 14, color: Colors.black),
                    ),
                    Text(
                      bookingModel.travelTo!,
                      style: const TextStyle(fontSize: 16, color: Colors.red),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 10),
            // Waiting Time
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [SizedBox(width: 5)],
            ),
            const SizedBox(height: 10),
            // Trip Type and Availability
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'نوع النقل: اقتصادي',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                Card(
                  color: Appcolors.background,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 5,
                    ),
                    child: Text(
                      bookingModel.status!,
                      style: TextStyle(color: Appcolors.forgroundbutton),
                    ),
                  ),
                ),
                // Text(bookingModel.status!,style: TextStyle(color: const Color.fromARGB(255, 200, 151, 4)),),
                const Text(
                  'متاح',
                  style: TextStyle(fontSize: 14, color: Colors.green),
                ),
              ],
            ),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // const Text('سعر الرحلة',
                // style: TextStyle(fontSize: 14, color: Colors.grey)),
                Text(
                  '${bookingModel.totalAmount} ريال سعودي',
                  style: const TextStyle(fontSize: 18, color: Colors.blue),
                ),
                ElevatedButton(
                  onPressed: () {
                    // reservationcontroller.travelsModelBooking = travelsModel;
                    // print(travelsModel.travelId);
                    // homeController.goToReservation();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Appcolors.background,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 12,
                    ),
                  ),
                  child: const Text('إلغاء الرحلة'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
