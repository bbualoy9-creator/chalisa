// โจทย์ที่ 4 : Function คำนวณพื้นที่สี่เหลี่ยม
// ให้นักศึกษาเขียน Function ชื่อ rectangleArea(int width, int height)
// โดย
//  • รับค่าความกว้างและความสูง
//  • ส่งค่าพื้นที่กลับ
// แสดงผลพื้นที่จาก main()
import 'dart:io';

void rectangleArea(int base, int height) {
  double area = (base * height) / 2;
  print("พื้นที่สามเหลี่ยมคือ $area");
}

void main() {
  stdout.write("ฐาน: ");
  String? a = stdin.readLineSync(); //รับค่า
  int base = int.parse(a!); //แปลง string เป็น int
  stdout.write("สูง: ");
  String? b = stdin.readLineSync();
  int height = int.parse(b!);
  rectangleArea(base, height); //เรียกใช้ฟังก์ชั่นโดยส่งค่า base กับ height
}
