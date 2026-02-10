class ProgrammingLanguage {
  final String name;
  final String designed;

  ProgrammingLanguage._(this.name, this.designed);

  factory ProgrammingLanguage.fromJson(Map<String, String> json) {
    return ProgrammingLanguage._(
      json['name'].toString(),
      json['designed'].toString(),
    );
  }
}
