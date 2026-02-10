import 'package:flutter/material.dart';
import '../../data/core/model/programming_language.dart';
import '../sl/ViewModelServiceLocator.dart';
import 'programming_languages_view_state.dart';

class ProgrammingLanguagesScreen extends StatelessWidget {
  const ProgrammingLanguagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final programmingLanguagesViewModel =
        ViewModelServiceLocator.getProgrammingLanguagesViewModel();

    return ListenableBuilder(
      listenable: programmingLanguagesViewModel.stateChangeNotifier,
      builder: (context, child) {
        return Scaffold(
          appBar: AppBar(
            centerTitle: true,
            title: const Text('Programming languages'),
          ),
          body: _body(
            programmingLanguagesViewModel.stateChangeNotifier.state,
            programmingLanguagesViewModel.detailsClicked,
          ),
        );
      },
    );
  }

  Widget _body(
    ProgrammingLanguagesViewState programmingLanguagesViewState,
    Function(BuildContext, String) detailsClicked,
  ) {
    if (programmingLanguagesViewState.isLoading) {
      return _loading();
    } else {
      return _programmingLanguages(
        programmingLanguagesViewState.programmingLanguages,
        detailsClicked,
      );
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

  Widget _programmingLanguages(
    List<ProgrammingLanguage> programmingLanguages,
    Function(BuildContext, String) detailsClicked,
  ) {
    return ListView.builder(
      padding: const EdgeInsets.all(8),
      itemCount: programmingLanguages.length,
      itemBuilder: (BuildContext context, int index) {
        return Card(
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  programmingLanguages[index].name,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text('Designed by ${programmingLanguages[index].designed}'),
                FilledButton.tonal(
                  onPressed: () =>
                      detailsClicked(context, programmingLanguages[index].name),
                  child: const Text('Details'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
