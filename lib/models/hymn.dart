class Hymn {
  final String title;
  final List<String>? chorus;
  final List<Verse> verses;

  const Hymn({required this.title, this.chorus, required this.verses});

  factory Hymn.fromJson(object) {
    return Hymn(
      title: object['title'].toString(),
      verses: List<Verse>.from(
        object['verses'].map((verse) => Verse.fromJson(verse)).toList(),
      ),
      chorus:
          object['chorus'] != null ? List<String>.from(object['chorus']) : null,
    );
  }
}

class Verse {
  final String? instructions;
  final List<String> lines;

  const Verse({required this.instructions, required this.lines});

  factory Verse.fromJson(object) {
    return Verse(
      instructions: object['instructions'] ?? '',
      lines: List<String>.from(object['lines']),
    );
  }
}
