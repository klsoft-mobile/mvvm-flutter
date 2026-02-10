import 'dart:convert';
import 'package:flutter/services.dart';
import 'api.dart';
import 'model/programming_language.dart';
import 'model/programming_language_details.dart';

class MockApiService implements Api {
  @override
  Future<List<ProgrammingLanguage>> getProgrammingLanguages() async {
    await Future.delayed(const Duration(seconds: 1)); //emulate network latency

    final jsonData = jsonDecode(
      await rootBundle.loadString('assets/data/programming_languages.json'),
    );
    final programmingLanguages = <ProgrammingLanguage>[];
    jsonData.forEach((item) {
      programmingLanguages.add(
        ProgrammingLanguage.fromJson(Map.castFrom(item)),
      );
    });
    return programmingLanguages;
  }

  @override
  Future<ProgrammingLanguageDetails> getProgrammingLanguageDetails(
    String name,
  ) async {
    await Future.delayed(const Duration(seconds: 1)); //emulate network latency

    final jsonData = jsonDecode(
      await rootBundle.loadString(
        'assets/data/${name.toLowerCase()}_details.json',
      ),
    );
    return ProgrammingLanguageDetails.fromJson(Map.castFrom(jsonData));
  }
}
