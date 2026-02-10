import '../../data/core/model/programming_language_details.dart';

abstract class ProgrammingLanguageDetailsManager {
  Future<ProgrammingLanguageDetails> getProgrammingLanguageDetails(String name);
}
