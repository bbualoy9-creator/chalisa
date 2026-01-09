/* โจทย์ที่ 2 : Function รับค่าพารามิเตอร์
ให้นักศึกษาเขียน Function ชื่อ showName(String name)
โดย
 • รับพารามิเตอร์เป็นชื่อผู้ใช้
 • แสดงผลข้อความ

Hello, <name> */
import 'dart:io';

void showWelcome(String name) {
  print("Hello, $name");
}

void main() {
  stdout.write("กรุณากรอกชื่อ: ");
  String name = stdin.readLineSync()!;
  showWelcome(name);
}