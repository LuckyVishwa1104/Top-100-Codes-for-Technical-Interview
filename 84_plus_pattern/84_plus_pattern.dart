// dart program to print a plus star pattern

import 'dart:io';

void plusPattern(int num) {
  for (int i = 0; i < num; i++) {
    int a = num ~/ 2;
    for (int j = 0; j < num; j++) {
      if (j == a || i == a) {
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

      if (num <= 0 || num > 20 || num%2==0) {
        print("Enter an odd number between 1 to 20");
      } else {
        plusPattern(num);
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
