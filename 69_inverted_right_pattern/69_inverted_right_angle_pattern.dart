// dart program to print invert star pattern in right angle alignment

import 'dart:io';

void invertedRightAngle(int num){
  for (int i = num; i>0; i--){
    for (int j=0; j<i; j++){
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
        invertedRightAngle(num);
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
