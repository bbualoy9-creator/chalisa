import 'dart:io';

void main() {
  //จุดเริ่มต้น
  List<String> std = []; //ประกาศตัวแปรแบบLitsรายการ  มีชนิดเป็น String
  //std=
  for (int i = 1; i <= 5; i++) {
    //ทำลูป
    //
    stdout.write("student $i:"); //
    String? students = stdin.readLineSync(); //
    std.add('$students'); //เพิ่ม
  }

  for (String n in std) {
    //
    print(n); //
  }
}
