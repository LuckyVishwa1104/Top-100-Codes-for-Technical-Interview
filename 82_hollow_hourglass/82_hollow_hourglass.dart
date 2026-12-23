import 'dart:io';

// dart program to print a hollow hour-glass start pattern

void hollowHourglass(int num) {
  int rng = 0;
  for (int i = num * 2; i > 1; i--) {
    if (i > num) {
      rng = i - num;
    } else {
      rng = num - i + 2;
    }
    for (int j = 0; j < num - rng; j++) {
      stdout.write("  ");
    }
    for (int k = 0; k < 2 * (rng) - 1; k++) {
      if (k == 0 || k == 2 * rng - 2 || rng == num) {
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
        hollowHourglass(num);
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
