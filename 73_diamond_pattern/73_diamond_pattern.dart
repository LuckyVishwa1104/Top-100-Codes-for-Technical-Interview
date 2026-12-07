// dart program to print diamond star pattern

import 'dart:io';

void diamondPattern(int num) {
  for (int i = 1; i <= num; i++) {
    for (int k = 0; k < num - i; k++) {
      stdout.write("  ");
    }
    for (int l = 0; l < 2 * i - 1; l++) {
      stdout.write("* ");
    }
    stdout.writeln();
  }
  for (int j = num - 1; j > 0; j--) {
    for (int m = 0; m < num - j; m++) {
      stdout.write("  ");
    }
    for (int n = 0; n < 2 * j - 1; n++) {
      stdout.write("* ");
    }
    stdout.writeln();
  }
}

void main(){
  try {
    while (true) {
      stdout.write("Enter number between 1 to 20 : ");
      int num = int.parse(stdin.readLineSync()!);

      if (num <= 0 || num > 20) {
        print("Enter a value between 1 to 20");
      } else {
        diamondPattern(num);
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

