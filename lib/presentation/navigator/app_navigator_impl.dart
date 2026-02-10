import 'package:flutter/material.dart';
import 'app_navigator.dart';
import 'screen.dart';
import '../langs/programming_languages_screen.dart';
import '../lang_details/programming_language_details_screen.dart';

class AppNavigatorImpl extends AppNavigator {
  @override
  Widget homeScreen() {
    return const ProgrammingLanguagesScreen();
  }

  @override
  void navigateTo(BuildContext context, Screen screen) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (context) => _getWidget(screen)));
  }

  Widget _getWidget(Screen screen) {
    return switch (screen) {
      ProgrammingLanguageDetails() => ProgrammingLanguageDetailsScreen(
        name: screen.name,
      ),
    };
  }

  @override
  void back(BuildContext context) {
    Navigator.pop(context);
  }
}
