import 'package:flutter/material.dart';
import 'package:movie_and_show_explorer/Services/api_service.dart';
import 'package:movie_and_show_explorer/models/movie.dart';
import 'package:movie_and_show_explorer/widgets/movie_grid.dart';

class SearchScreen extends StatefulWidget{
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  List<Movie> results = [];
  bool isLoading = false;

  void _search(String query) async {
    if (query.isEmpty) return;
    setState(() => isLoading = true);
    results = await ApiService.searchMulti(query);
    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search movies and shows...',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: _search,
            ),
          ),
          Expanded(
            child: isLoading
                ? const Center(child: CircularProgressIndicator())
                : MovieGrid(movies: results),
          )
        ]
      )
    );
  }
}