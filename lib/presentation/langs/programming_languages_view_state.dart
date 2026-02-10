import '../../data/core/model/programming_language.dart';

class ProgrammingLanguagesViewState {
  final List<ProgrammingLanguage> programmingLanguages;
  final bool isLoading;

  ProgrammingLanguagesViewState({
    required this.programmingLanguages,
    required this.isLoading,
  });

  ProgrammingLanguagesViewState copyWith({
    List<ProgrammingLanguage>? programmingLanguages,
    bool? isLoading,
  }) => ProgrammingLanguagesViewState(
    programmingLanguages: programmingLanguages ?? this.programmingLanguages,
    isLoading: isLoading ?? this.isLoading,
  );
}
