// dart program to print hollow inverted star pattern

import 'dart:io';

void hollowInvertedPyramid(int num) {
  for (int i = num; i > 0; i--) {
    for (int k = 0; k < num - 1; k++) {
      stdout.write("  ");
    }
    for (int j = (2 * i - 1); j > 0; j--) {
      if (i == num || j == 1 || j == (2 * i - 1)) {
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
        hollowInvertedPyramid(num);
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
