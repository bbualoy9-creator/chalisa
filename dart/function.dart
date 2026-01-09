import 'dart:io';

void student(String fname, int age) {
  print("ชื่อ $fname อายุ $age ปี");
}

void main() {
  stdout.write("กรุณากรอกซื้อนามสกุล: ");
  String? fn = stdin.readLineSync();
  stdout.write("กรุณากรอกอายุ: ");
  String? a = stdin.readLineSync();
  int age = int.parse("$a");
  student("$fn", age);
}
