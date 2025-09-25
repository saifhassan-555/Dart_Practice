import 'dart:io';

void main() {
  stdout.write("Enter range (start end): ");
  List<String> input = stdin.readLineSync()!.split(" ");
  int start = int.parse(input[0]);
  int end = int.parse(input[1]);

  List<int> primes = [];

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
        primes.add(num);
      }
    }
  }

  print("\nPrime numbers between $start and $end:");
  print(primes.join(" , "));

  print("Total prime numbers found : ${primes.length}");

  if (primes.isNotEmpty) {
    print("Largest prime in range : ${primes.last}");
  } else {
    print("No prime numbers found in this range.");
  }
}
