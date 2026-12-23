// dart program to display pascal triangle star pattern

import 'dart:io';

void pascalTriangle(int num) {
  for (int i = 1; i <= num; i++) {
    for (int j = 0; j < (num - 1); j++) {
      stdout.write("  ");
    }
    for (int k = 0; k < i; k++) {
      stdout.write("* ");
    }
    stdout.writeln();
  }
}

void hollowPascalTriangle(int num) {
  for (int i = 1; i <= num; i++) {
    for (int j = 0; j < (num - 1); j++) {
      stdout.write("  ");
    }
    for (int k = 0; k < i; k++) {
      if (k == 0 || k == i - 1 || i == num) {
        stdout.write("* ");
      } else {
        stdout.write("  ");
      }
    }
    stdout.writeln();
  }
}

void main() {
  try {
    while (true) {
      stdout.write("Enter number between 1 to 20 : ");
      int num = int.parse(stdin.readLineSync()!);

      if (num <= 0 || num > 20) {
        print("Enter a value between 1 to 20");
      } else {
        stdout.writeln("Pascal triangle");
        pascalTriangle(num);
        stdout.writeln();
        stdout.writeln("Hollow pascal triangle");
        hollowPascalTriangle(num);
      }

      stdout.write("Do you want to continue the program (y/n) : ");
      String choice = stdin.readLineSync()!.toLowerCase();

      if (choice == "n") {
        print("Program finished");
        break;
      }
    }
  } on FormatException catch (e) {
    print("Invalid input : $e");
  } on Exception catch (e) {
    print("Exception caught : $e");
  }
}
