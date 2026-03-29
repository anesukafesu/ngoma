import 'package:flutter/material.dart';
import 'package:ngoma/models/hymn.dart';

class HymnDetails extends StatelessWidget {
  final Hymn hymn;
  const HymnDetails({
    super.key,
    required this.hymn,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(hymn.title),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 20.0,
            vertical: 10.0,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (hymn.chorus != null && hymn.chorus!.isNotEmpty)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Chorus',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    ...hymn.chorus!.map((line) {
                      return Text(
                        line,
                        style: const TextStyle(
                          fontStyle: FontStyle.italic,
                          fontSize: 18,
                        ),
                      );
                    })
                  ],
                ),
              SizedBox(
                height: hymn.chorus != null ? 20 : 0,
              ),
              ...hymn.verses.map(
                (Verse verse) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (verse.instructions != null &&
                              verse.instructions!.isNotEmpty)
                            Text(
                              verse.instructions as String,
                              style: const TextStyle(
                                fontStyle: FontStyle.italic,
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ...verse.lines.map(
                            (line) => Padding(
                              padding: const EdgeInsets.symmetric(vertical: 3),
                              child: Text(
                                line,
                                style: const TextStyle(fontSize: 18),
                              ),
                            ),
                          ),
                        ]),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
