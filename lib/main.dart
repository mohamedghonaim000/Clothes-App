import 'package:clothes/Core/Network/Dio_Helper.dart';
import 'package:clothes/Feature/Screens/Account/Account.dart';
import 'package:clothes/Feature/Screens/Auth/SignIn/SignIn.dart';
import 'package:clothes/Feature/Screens/Cart/Cart.dart';
import 'package:clothes/Feature/Screens/Details/Details.dart';
import 'package:clothes/Feature/Screens/Home/Home.dart';
import 'package:clothes/Feature/Screens/Nav/Nav.dart';
import 'package:clothes/Feature/Screens/Splash/Splash.dart';
import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  DioHelper.initDio();
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Splash(),
    );
  }
}


