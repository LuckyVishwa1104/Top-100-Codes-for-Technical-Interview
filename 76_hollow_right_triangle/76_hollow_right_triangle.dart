// dart program to print a hollow right angle triangle star pattern

import 'dart:io';

void hollowRightAngle(int num){
  for (int i = 1; i < num + 1; i++){
    for (int j = 1; j < i+1; j++){
      if (j==1 || i==j || i==num){
        stdout.write("* ");
      }
      else{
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
        hollowRightAngle(num);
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
