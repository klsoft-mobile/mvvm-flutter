import '../../data/core/model/programming_language_details.dart';

class ProgrammingLanguageDetailsViewState {
  final ProgrammingLanguageDetails? programmingLanguageDetails;
  final bool isLoading;

  ProgrammingLanguageDetailsViewState({
    required this.programmingLanguageDetails,
    required this.isLoading,
  });

  ProgrammingLanguageDetailsViewState copyWith({
    ProgrammingLanguageDetails? programmingLanguageDetails,
    bool? isLoading,
  }) => ProgrammingLanguageDetailsViewState(
    programmingLanguageDetails: programmingLanguageDetails ?? this.programmingLanguageDetails,
    isLoading: isLoading ?? this.isLoading,
  );
}
