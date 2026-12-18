// dart program to print hollow pyramid star pattern

import 'dart:io';

void hollowPyramid(int num) {
  for (int i = 1; i < num + 1; i++) {
    for (int j = 1; j < (num - i)+1; j++) {
      stdout.write("  ");
    }
    for (int k = 1; k < (2*i - 1)+1; k++) {
      if (k == 1 || k == (2 * i - 1) || i == num) {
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
        hollowPyramid(num);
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
