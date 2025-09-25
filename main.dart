import 'dart:io';
import 'dart:math';

void main() {
  Random random = Random();
  int secret = random.nextInt(100) + 1;
  int attempts = 0;
  bool guessed = false;

  print("Guess the number between 1 and 100!");
  print("Secret (for testing): $secret");

  while (!guessed) {
    stdout.write("Enter your guess: ");
    int guess = int.parse(stdin.readLineSync()!);
    attempts++;

    if (guess == secret) {
      print("Correct! You guessed it in $attempts attempts.");
      guessed = true;
    } else if (guess < secret) {
      print("Too low, try again.");
    } else {
      print("Too high, try again.");
    }
  }
}
