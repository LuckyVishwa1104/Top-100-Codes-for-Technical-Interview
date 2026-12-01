// dart program to print star pattern in right alligned format

import 'dart:io';

void rightAllignPattern(int num) {
  for (int i = 1; i < num + 1; i++) {
    for (int j = 0; j < (num - i); j++) stdout.write(" ");
    for (int j = 0; j < i; j++) stdout.write("* ");
    stdout.writeln();
  }
}



