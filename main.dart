import 'dart:io';

void main() {
  // 1. Input
  print("Enter text : ");
  String text = stdin.readLineSync() ?? "";

  // 2. Characters (including spaces)
  int characters = text.length;

  // 3. Words (split by spaces)
  List<String> words = text.toLowerCase().split(" ");
  words.removeWhere((w) => w.trim().isEmpty);
  int wordCount = words.length;

  // 4. Sentences (split by . ! ?)
  List<String> sentences = text.split(RegExp(r"[.!?]"));
  sentences.removeWhere((s) => s.trim().isEmpty);
  int sentenceCount = sentences.length;

  // 5. Word frequency
  Map<String, int> wordFreq = {};
  for (var w in words) {
    wordFreq[w] = (wordFreq[w] ?? 0) + 1;
  }

  // Find most frequent word
  String mostWord = "";
  int mostCount = 0;
  wordFreq.forEach((word, count) {
    if (count > mostCount) {
      mostWord = word;
      mostCount = count;
    }
  });

  // 6. Vowels and consonants
  int vowels = 0, consonants = 0;
  for (var ch in text.toLowerCase().split('')) {
    if ("aeiou".contains(ch)) {
      vowels++;
    } else if (RegExp(r"[a-z]").hasMatch(ch)) {
      consonants++;
    }
  }

  // 7. Unique words
  int uniqueWords = words.toSet().length;

  // --- Output ---
  print("\nAnalysis Results :");
  print("Characters : $characters ( including spaces )");
  print("Words : $wordCount");
  print("Sentences : $sentenceCount");
  print("Most frequent word : \"$mostWord\" ( appears $mostCount times )");
  print("Vowels : $vowels , Consonants : $consonants");
  print("Unique words : $uniqueWords");
}
