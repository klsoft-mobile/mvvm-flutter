import '../../data/core/model/programming_language.dart';
import '../../data/langs/programming_languages_data_source.dart';
import 'programming_languages_manager.dart';

class ProgrammingLanguagesManagerImpl implements ProgrammingLanguagesManager {
  final ProgrammingLanguagesDataSource _programmingLanguagesDataSource;

  ProgrammingLanguagesManagerImpl(this._programmingLanguagesDataSource);

  @override
  Future<List<ProgrammingLanguage>> getProgrammingLanguages() {
    return _programmingLanguagesDataSource.getProgrammingLanguages();
  }
}
