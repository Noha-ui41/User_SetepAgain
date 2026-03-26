import 'package:flutter/material.dart';

class CustomSearch extends SearchDelegate {
  List<String> data = ["Order", "Doctor", "Appointment"];

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [IconButton(onPressed: () => query = "", icon: Icon(Icons.close))];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
        onPressed: () => close(context, null),
        icon: Icon(Icons.arrow_back));
  }

  @override
  Widget buildResults(BuildContext context) {
    return Center(child: Text(query));
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    var results = data
        .where((e) => e.toLowerCase().contains(query.toLowerCase()))
        .toList();

    return ListView(
      children: results.map((e) => ListTile(title: Text(e))).toList(),
    );
  }
}