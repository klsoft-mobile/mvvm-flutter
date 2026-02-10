import '../core/model/programming_language_details.dart';

abstract class ProgrammingLanguageDetailsDataSource {
  Future<ProgrammingLanguageDetails> getProgrammingLanguageDetails(String name);
}
