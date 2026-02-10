import '../../domain/lang_details/programming_language_details_manager.dart';
import '../core/StateChangeNotifier.dart';
import 'programming_language_details_view_state.dart';

class ProgrammingLanguageDetailsViewModel {
  final ProgrammingLanguageDetailsManager _programmingLanguageDetailsManager;
  final StateChangeNotifier<ProgrammingLanguageDetailsViewState>
  stateChangeNotifier = StateChangeNotifier(
    ProgrammingLanguageDetailsViewState(
      programmingLanguageDetails: null,
      isLoading: true,
    ),
  );

  ProgrammingLanguageDetailsViewModel(this._programmingLanguageDetailsManager);

  void setLangName(String name) {
    _getProgrammingLanguageDetails(name);
  }

  void _getProgrammingLanguageDetails(String name) {
    stateChangeNotifier.setState(
      stateChangeNotifier.state.copyWith(isLoading: true),
    );
    _programmingLanguageDetailsManager
        .getProgrammingLanguageDetails(name)
        .then((programmingLanguageDetails) {
          stateChangeNotifier.setState(
            stateChangeNotifier.state.copyWith(
              programmingLanguageDetails: programmingLanguageDetails,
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

  void updateClicked(String name) {
    _getProgrammingLanguageDetails(name);
  }
}
