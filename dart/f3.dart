//โจทย์ที่ 3 : Function คำนวณผลรวม
// ให้นักศึกษาเขียน Function ชื่อ sum(int a, int b)
// โดย
//  • รับค่าจำนวนเต็ม 2 ค่า
//  • ส่งค่าผลรวมกลับ (return)
// แสดงผลลัพธ์จาก main()
// Sum = 15
import 'dart:io';

void sum(int a, int b) {
  print("Sum = ${a + b}");
}

void main() {
  stdout.write("กรุณากรอกจำนวนเต็มตัวที่ 1: ");
  int a = int.parse(stdin.readLineSync()!);
  stdout.write("กรุณากรอกจำนวนเต็มตัวที่ 2: ");
  int b = int.parse(stdin.readLineSync()!);
  sum(a, b);
}