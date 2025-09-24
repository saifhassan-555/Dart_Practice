import 'dart:io';

void main() {
  List<int> numbers = [];

  print("Enter numbers (0 to stop):");

  while (true) {
    int num = int.parse(stdin.readLineSync()!);

    if (num == 0) {
      break;
    }

    numbers.add(num);
  }

  if (numbers.isEmpty) {
    print("No numbers were entered.");
    return;
  }

  int sum = 0;
  int evenCount = 0;
  int oddCount = 0;
  int maxNum = numbers[0];
  int minNum = numbers[0];

  for (int num in numbers) {
    sum += num;

    if (num > maxNum) {
      maxNum = num;
    }

    if (num < minNum) {
      minNum = num;
    }

    if (num % 2 == 0) {
      evenCount++;
    } else {
      oddCount++;
    }
  }

  double average = sum / numbers.length;

  print("\nAnalysis Results:");
  print("Numbers entered: $numbers");
  print("Count: ${numbers.length} numbers");
  print("Sum: $sum");
  print("Average: ${average.toStringAsFixed(1)}");
  print("Maximum: $maxNum");
  print("Minimum: $minNum");
  print("Even numbers: $evenCount");
  print("Odd numbers: $oddCount");
}
