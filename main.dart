import 'dart:io';

void main() {
  print("Enter Text:");
  String text = stdin.readLineSync()!;
  int charCount = text.length;

  List<String> words = text.split("");
  words.removeWhere((w) => w.trim().isEmpty);
  int wordCount = words.length;

  int sentence = text.split("").where((s) => s.trim().isNotEmpty).length;
}
