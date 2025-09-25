import 'dart:io';

void main() {
  print("Enter the starting number:");
  int start = int.parse(stdin.readLineSync()!);

  print("Enter the ending number:");
  int end = int.parse(stdin.readLineSync()!);

  print("\nPrime numbers between $start and $end are:");

  for (int num = start; num <= end; num++) {
    if (num > 1) {
      bool isPrime = true;

      for (int i = 2; i * i <= num; i++) {
        if (num % i == 0) {
          isPrime = false;
          break;
        }
      }

      if (isPrime) {
        stdout.write("$num ");
      }
    }
  }
}
