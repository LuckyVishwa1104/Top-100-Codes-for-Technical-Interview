// dart program to print holllow square star pattern

import 'dart:io';

void hollowSquare(int num) {
  for (int i = 0; i < num; i++) {
    for (int j = 0; j < num; j++) {
      if (i == 0 || i == (num - 1) || j == 0 || j == (num - 1)) {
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
        hollowSquare(num);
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
