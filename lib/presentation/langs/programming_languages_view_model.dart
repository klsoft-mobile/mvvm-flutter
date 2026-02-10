import 'package:flutter/cupertino.dart';
import '../navigator/app_navigator.dart';
import '../navigator/screen.dart';
import 'programming_languages_view_state.dart';
import '../core/StateChangeNotifier.dart';
import '../../domain/langs/programming_languages_manager.dart';

class ProgrammingLanguagesViewModel {
  final ProgrammingLanguagesManager _programmingLanguagesManager;
  final AppNavigator _appNavigator;
  final StateChangeNotifier<ProgrammingLanguagesViewState> stateChangeNotifier =
      StateChangeNotifier(
        ProgrammingLanguagesViewState(
          programmingLanguages: [],
          isLoading: true,
        ),
      );

  ProgrammingLanguagesViewModel(
    this._programmingLanguagesManager,
    this._appNavigator,
  ) {
    _getProgrammingLanguages();
  }

  void _getProgrammingLanguages() {
    _programmingLanguagesManager
        .getProgrammingLanguages()
        .then((programmingLanguages) {
          stateChangeNotifier.setState(
            stateChangeNotifier.state.copyWith(
              programmingLanguages: programmingLanguages,
              isLoading: false,
            ),
          );
        })
        .catchError((error) {
          stateChangeNotifier.setState(
            stateChangeNotifier.state.copyWith(isLoading: false),
          );
        });
  }

  void detailsClicked(BuildContext context, String name) {
    _appNavigator.navigateTo(context, ProgrammingLanguageDetails(name: name));
  }
}
