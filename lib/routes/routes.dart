import 'package:flutter/material.dart';

import '../MVVM/UI/splash_screen.dart';

class Routes{
  static Map<String ,  Widget Function (BuildContext)> routes={
    SplashScreen.id : (context) => const SplashScreen(),
  };
}