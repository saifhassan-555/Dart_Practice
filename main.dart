import 'dart:io';

void main() {
  print("Enter text : ");
  String text = stdin.readLineSync() ?? "";

  int characters = text.length;

  List<String> words = text.toLowerCase().split(" ");
  words.removeWhere((w) => w.trim().isEmpty);
  int wordCount = words.length;

  List<String> sentences = text.split(RegExp(r"[.!?]"));
  sentences.removeWhere((s) => s.trim().isEmpty);
  int sentenceCount = sentences.length;

  Map<String, int> wordFreq = {};
  for (var w in words) {
    wordFreq[w] = (wordFreq[w] ?? 0) + 1;
  }

  String mostWord = "";
  int mostCount = 0;
  wordFreq.forEach((word, count) {
    if (count > mostCount) {
      mostWord = word;
      mostCount = count;
    }
  });

  int vowels = 0, consonants = 0;
  for (var ch in text.toLowerCase().split('')) {
    if ("aeiou".contains(ch)) {
      vowels++;
    } else if (RegExp(r"[a-z]").hasMatch(ch)) {
      consonants++;
    }
  }

  int uniqueWords = words.toSet().length;

  print("\nAnalysis Results :");
  print("Characters : $characters ( including spaces )");
  print("Words : $wordCount");
  print("Sentences : $sentenceCount");
  print("Most frequent word : \"$mostWord\" ( appears $mostCount times )");
  print("Vowels : $vowels , Consonants : $consonants");
  print("Unique words : $uniqueWords");
}
