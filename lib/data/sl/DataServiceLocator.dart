import '../core/api.dart';
import '../core/mock_api_service.dart';
import '../lang_details/programming_language_details_data_source.dart';
import '../lang_details/programming_language_details_source_impl.dart';
import '../langs/programming_languages_data_source.dart';
import '../langs/programming_languages_data_source_impl.dart';

class DataServiceLocator {
  static Api getApi() {
    return MockApiService();
  }

  static ProgrammingLanguagesDataSource getProgrammingLanguagesDataSource() {
    return ProgrammingLanguagesDataSourceImpl(getApi());
  }

  static ProgrammingLanguageDetailsDataSource getProgrammingLanguageDetailsDataSource() {
    return ProgrammingLanguageDetailsDataSourceImpl(getApi());
  }
}
