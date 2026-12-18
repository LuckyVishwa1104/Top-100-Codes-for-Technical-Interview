// dart program to print a hollow diamond star pattern

import 'dart:io';

void hollowDiamond(int num) {
  for (int ii = 1; ii < num * 2; ii++) {
    int rangeValue = 1;
    if (ii > num) {
      rangeValue = ii - num;
    } else {
      rangeValue = num - ii;
    }
    for (int jj = 0; jj < rangeValue; jj++) stdout.write("  ");
    for (int kk = 0; kk < (2 * (num - rangeValue) - 1); kk++) {
      if (kk == 0 || kk == 2 * (num - rangeValue) - 1 - 1) {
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
        hollowDiamond(num);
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
