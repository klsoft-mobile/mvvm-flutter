import 'model/programming_language.dart';
import 'model/programming_language_details.dart';

abstract class Api {
  Future<List<ProgrammingLanguage>> getProgrammingLanguages();

  Future<ProgrammingLanguageDetails> getProgrammingLanguageDetails(String name);
}
