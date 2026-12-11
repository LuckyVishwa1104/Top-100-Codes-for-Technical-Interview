// Dart program to print a butterfly star patter

import 'dart:io';

void star(int cnt) {for (int i =0; i < cnt; i++) stdout.write("* ");}

void butterflyPattern(int num){
  int rng = 0;
  for (int i = 1; i < num*2; i++){
     if (i <= num) {
      rng = i;
    } else {
      rng = num * 2 - i;
    }
    star(rng);
    for (int j = 0; j < 2*(num - rng); j ++) stdout.write("  ");
    star(rng);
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
        butterflyPattern(num);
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

