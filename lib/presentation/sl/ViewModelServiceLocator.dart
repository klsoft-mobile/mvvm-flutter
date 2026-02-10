import 'NavigatorServiceLocator.dart';
import '../../domain/sl/ManagerServiceLocator.dart';
import '../lang_details/programming_language_details_view_model.dart';
import '../langs/programming_languages_view_model.dart';

class ViewModelServiceLocator {
  static ProgrammingLanguagesViewModel getProgrammingLanguagesViewModel() {
    return ProgrammingLanguagesViewModel(
      ManagerServiceLocator.getProgrammingLanguagesManager(),
      NavigatorServiceLocator.getAppNavigator(),
    );
  }

  static ProgrammingLanguageDetailsViewModel
  getProgrammingLanguageDetailsViewModel() {
    return ProgrammingLanguageDetailsViewModel(
      ManagerServiceLocator.getProgrammingLanguageDetailsManager(),
    );
  }
}
