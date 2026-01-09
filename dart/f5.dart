// โจทย์ที่ 5 : Function ตรวจสอบเลขคู่–คี่
// ให้นักศึกษาเขียน Function ชื่อ checkEvenOdd(int number)
// โดย
//  • รับค่าจำนวนเต็ม 1 ค่า
//  • ถ้าเป็นเลขคู่ให้แสดง "Even Number"
//  • ถ้าเป็นเลขคี่ให้แสดง "Odd Number"
// */
import 'dart:io';

void checkEvenOdd(int number) {
  if (number % 2 == 0) {
    print("เลขคู่");
  } else {
    print("เลขคี่");
  }
}

void main() {
  stdout.write('กรอกจำนวนเต็ม: ');
  int number = int.parse(stdin.readLineSync()!);

  checkEvenOdd(number);
}
