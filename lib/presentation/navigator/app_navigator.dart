import 'package:flutter/cupertino.dart';
import 'screen.dart';

abstract class AppNavigator {
  Widget homeScreen();

  void navigateTo(BuildContext context, Screen screen);

  void back(BuildContext context);
}
