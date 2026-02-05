import 'package:get/get.dart';
import 'package:travel/core/midleware.dart';
import 'package:travel/view/screan/HomeBottombar.dart';
import 'package:travel/view/screan/Myreservations.dart';
import 'package:travel/view/screan/addtravelers.dart';
import 'package:travel/view/screan/auth/login.dart';
import 'package:travel/view/screan/auth/signup.dart';
import 'package:travel/view/screan/homescrean.dart';
import 'package:travel/view/screan/pageReservation.dart';
import 'package:travel/view/screan/reservationConfirm.dart';
import 'package:travel/view/screan/searchTravels.dart';
import 'package:travel/view/screan/travelers.dart';

class Routes {
  static const String Home = "/home";
  static const String HomeScrean = "/homescrean";
  static const String Traveler = "/traveler";
  static const String MyReservation = "/myreservation";
  static const String AddTraveler = "/addtraveler";
  static const String EditTraveleler = "/edittraveler";
  static const String Reservation = "/reservation";
  static const String ReservationConfirm = '/reservationconfirm';
  static const String SearhTravels = "/searchtravels";
  static const String Login = "/login";
  static const String SignUp = "/signup";
}

List<GetPage<dynamic>>? routeapp = [
  GetPage(name: Routes.Home, page: () => const Home()),
  GetPage(name: Routes.HomeScrean, page: () => const Homescrean()),
  GetPage(name: Routes.Traveler, page: () => const Travelers()),
  GetPage(name: Routes.MyReservation, page: () => const MyReservations()),
  GetPage(
      name: Routes.AddTraveler,
      page: () => const Addtravelers(
            action: "add",
          ),
      middlewares: [Authmiddleware()]),
  GetPage(
      name: Routes.EditTraveleler,
      page: () => const Addtravelers(action: "edit")),
  GetPage(
      name: Routes.Reservation,
      page: () => const Reservation(),
      middlewares: [Authmiddleware()]),
  GetPage(
      name: Routes.ReservationConfirm, page: () => const Reservationconfirm()),
  GetPage(name: Routes.SearhTravels, page: () => const Searchtravels()),
  GetPage(name: Routes.Login, page: () => const LoginPage()),
  GetPage(name: Routes.SignUp, page: () => const SignUpPage())
];
