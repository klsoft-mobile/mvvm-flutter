import '../core/api.dart';
import '../core/model/programming_language.dart';
import 'programming_languages_data_source.dart';

class ProgrammingLanguagesDataSourceImpl implements ProgrammingLanguagesDataSource {
  final Api _api;

  ProgrammingLanguagesDataSourceImpl(this._api);

  @override
  Future<List<ProgrammingLanguage>> getProgrammingLanguages() {
    return _api.getProgrammingLanguages();
  }
}
