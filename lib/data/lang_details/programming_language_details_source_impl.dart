import '../core/api.dart';
import '../core/model/programming_language_details.dart';
import 'programming_language_details_data_source.dart';

class ProgrammingLanguageDetailsDataSourceImpl implements ProgrammingLanguageDetailsDataSource {
  final Api _api;

  ProgrammingLanguageDetailsDataSourceImpl(this._api);

  @override
  Future<ProgrammingLanguageDetails> getProgrammingLanguageDetails(String name) {
    return _api.getProgrammingLanguageDetails(name);
  }
}
