import 'dart:io';
import 'dart:math';

void main() {
  while (true) {
    print("\n Calculator Menu");
    print("1. Addition");
    print("2. Subtraction");
    print("3. Multiplication");
    print("4. Division");
    print("5. Power");
    print("6. Exit");

    print("Kindly Choose 1 Option");
    int choice = int.parse(stdin.readLineSync()!);

    if (choice == 6) {
      print("Existing .... Good Bye");
      break;
    }
    if (choice < 1 || choice > 6) {
      print("Invalid Choice! Please Select Again");
      continue;
    }

    print("Enter First Number");
    double num1 = double.parse(stdin.readLineSync()!);

    print("Enter Second Number");
    double num2 = double.parse(stdin.readLineSync()!);

    double result;

    switch (choice) {
      case 1:
        result = num1 + num2;
        print("Result: $num1 + $num2 = $result");
        break;

      case 2:
        result = num1 - num2;
        print("Result: $num1 - $num2 = $result");
        break;

      case 3:
        result = num1 * num2;
        print("Result: $num1 * $num2 = $result");
        break;

      case 4:
        if (num == 0) {
          print("Error: Division by zero");
        } else {
          result = num1 / num2;
          print("Result: $num1 / $num2 = $result");
        }
        break;

      case 5:
        result = pow(num1, num2).toDouble();
        print("Result: $num1 ^ $num2 = $result");
        break;
    }
  }
}
