class DictionaryEntry {
  int? id;
  String word;
  String meaning;

  DictionaryEntry({this.id, required this.word, required this.meaning});

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'word': word,
      'meaning': meaning,
    };
  }

  factory DictionaryEntry.fromMap(Map<String, dynamic> map) {
    return DictionaryEntry(
      id: map['id'],
      word: map['word'],
      meaning: map['meaning'],
    );
  }
}
