import '../core/model/programming_language.dart';

abstract class ProgrammingLanguagesDataSource {
  Future<List<ProgrammingLanguage>> getProgrammingLanguages();
}
