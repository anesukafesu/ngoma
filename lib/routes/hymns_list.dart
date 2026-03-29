import 'package:flutter/material.dart';
import 'package:ngoma/models/hymn.dart';
import 'package:ngoma/routes/hymn_details.dart';

class HymnsList extends StatelessWidget {
  final List<Hymn> hymns;
  const HymnsList({super.key, required this.hymns});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: hymns.length,
      itemBuilder: (BuildContext context, int index) {
        Hymn hymn = hymns[index];
        return ListTile(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => HymnDetails(
                  hymn: hymn,
                ),
              ),
            );
          },
          title: Text(
            hymn.title,
            style: const TextStyle(fontSize: 18),
          ),
          leading: Text((index + 1).toString()),
        );
      },
    );
  }
}
