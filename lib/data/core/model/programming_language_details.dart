class ProgrammingLanguageDetails {
  final String name;
  final String description;

  ProgrammingLanguageDetails._(this.name, this.description);

  factory ProgrammingLanguageDetails.fromJson(Map<String, String> json) {
    return ProgrammingLanguageDetails._(
      json['name'].toString(),
      json['description'].toString(),
    );
  }
}
