import 'package:flutter/material.dart';
import 'package:ngoma/routes/hymns_list.dart';
import 'package:ngoma/models/hymn.dart';
import 'package:ngoma/services/hymns.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late Future<List<Hymn>> hymnsFuture;

  @override
  void initState() {
    super.initState();
    hymnsFuture = getHymns();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ngoma'),
        centerTitle: true,
      ),
      body: FutureBuilder<List<Hymn>>(
        future: hymnsFuture,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return HymnsList(
              hymns: snapshot.data as List<Hymn>,
            );
          } else if (snapshot.hasError) {
            return const Text('Something went wrong');
          } else {
            return const CircularProgressIndicator();
          }
        },
      ),
    );
  }
}
