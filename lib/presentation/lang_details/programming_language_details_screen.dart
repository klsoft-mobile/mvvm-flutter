import 'package:flutter/material.dart';
import '../../data/core/model/programming_language_details.dart';
import '../sl/ViewModelServiceLocator.dart';
import 'programming_language_details_view_state.dart';

class ProgrammingLanguageDetailsScreen extends StatelessWidget {
  final String name;

  const ProgrammingLanguageDetailsScreen({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    final programmingLanguagesViewModel =
        ViewModelServiceLocator.getProgrammingLanguageDetailsViewModel();
    programmingLanguagesViewModel.setLangName(name);

    return ListenableBuilder(
      listenable: programmingLanguagesViewModel.stateChangeNotifier,
      builder: (context, child) {
        return Scaffold(
          appBar: AppBar(centerTitle: true, title: Text(name)),
          body: _body(
            programmingLanguagesViewModel.stateChangeNotifier.state,
            () => programmingLanguagesViewModel.updateClicked(name),
          ),
        );
      },
    );
  }

  Widget _body(
    ProgrammingLanguageDetailsViewState programmingLanguageDetailsViewState,
    Function() updateClicked,
  ) {
    if (programmingLanguageDetailsViewState.isLoading) {
      return _loading();
    } else {
      ProgrammingLanguageDetails? programmingLanguageDetails =
          programmingLanguageDetailsViewState.programmingLanguageDetails;
      if (programmingLanguageDetails != null) {
        return _programmingLanguagesDetails(programmingLanguageDetails);
      }
      return _error(updateClicked);
    }
  }

  Widget _loading() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[const CircularProgressIndicator()],
      ),
    );
  }

  Widget _programmingLanguagesDetails(
    ProgrammingLanguageDetails programmingLanguageDetails,
  ) {
    return Padding(
      padding: EdgeInsets.all(16.0),
      child: Text(programmingLanguageDetails.description),
    );
  }

  Widget _error(Function() updateClicked) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Text('Something got wrong.'),
          FilledButton.tonal(
            onPressed: () => updateClicked(),
            child: const Text('Update'),
          ),
        ],
      ),
    );
  }
}
