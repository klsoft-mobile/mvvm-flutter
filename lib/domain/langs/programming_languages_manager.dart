import '../../data/core/model/programming_language.dart';

abstract class ProgrammingLanguagesManager {
  Future<List<ProgrammingLanguage>> getProgrammingLanguages();
}
