import '../../data/core/model/programming_language_details.dart';
import '../../data/lang_details/programming_language_details_data_source.dart';
import 'programming_language_details_manager.dart';

class ProgrammingLanguageDetailsManagerImpl implements ProgrammingLanguageDetailsManager {
  final ProgrammingLanguageDetailsDataSource _programmingLanguageDetailsDataSource;

  ProgrammingLanguageDetailsManagerImpl(
    this._programmingLanguageDetailsDataSource,
  );

  @override
  Future<ProgrammingLanguageDetails> getProgrammingLanguageDetails(String name) {
    return _programmingLanguageDetailsDataSource.getProgrammingLanguageDetails(name);
  }
}
