// dart program to print a pyramid star pattern in reverse format

import 'dart:io';

void reversePyramid(int num){
  for (int i =num; i>0; i--){
    for(int j =0; j<num-i; j++) stdout.write("  ");
    for (int k =0; k<(2*i -1); k++) stdout.write("* ");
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
        reversePyramid(num);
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
