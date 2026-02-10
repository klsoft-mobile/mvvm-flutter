import '../../data/sl/DataServiceLocator.dart';
import '../lang_details/programming_language_details_manager.dart';
import '../lang_details/programming_language_details_manager_impl.dart';
import '../langs/programming_languages_manager.dart';
import '../langs/programming_languages_manager_impl.dart';

class ManagerServiceLocator {
  static ProgrammingLanguagesManager getProgrammingLanguagesManager() {
    return ProgrammingLanguagesManagerImpl(DataServiceLocator.getProgrammingLanguagesDataSource(),
    );
  }

  static ProgrammingLanguageDetailsManager getProgrammingLanguageDetailsManager() {
    return ProgrammingLanguageDetailsManagerImpl(
      DataServiceLocator.getProgrammingLanguageDetailsDataSource(),
    );
  }
}
