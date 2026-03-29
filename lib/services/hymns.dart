import 'package:ngoma/models/hymn.dart';
import 'package:flutter/services.dart';
import 'dart:convert';

Future<List<Hymn>> getHymns() async {
  String hymnsText = await rootBundle.loadString('assets/data/hymns.json');
  List<Hymn> hymns = [];

  dynamic hymnsObject = json.decode(hymnsText);

  for (Map hymn in hymnsObject) {
    hymns.add(Hymn.fromJson(hymn));
  }

  return hymns;
}
