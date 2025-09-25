import 'dart:io';
import 'dart:math';

void main() {
  Random random = Random();
  int secret = random.nextInt(100) + 1;
  int attempts = 0;
  bool guessed = false;

  print("I ’ m thinking of a number between 1 -100");
  print("Secret (for testing): $secret");

  while (!guessed) {
    print("Enter your guess: ");
    int guess = int.parse(stdin.readLineSync()!);
    attempts++;

    if (guess == secret) {
      print("Correct! You guessed it in $attempts attempts.");
      guessed = true;
    } else if (guess <= 0) {
      print("Please Enter Number Greater than 1");
    } else if (guess >= secret - 10 && guess <= secret + 10) {
      print("You are Too close");
    } else if (guess < secret) {
      print("Too low, try again.");
    } else {
      print("Too high, try again.");
    }
  }
}
