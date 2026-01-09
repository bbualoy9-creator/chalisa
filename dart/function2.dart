import 'dart:io';

void sudkunlal(int sudkun) //ประกาศฟังก์ชันชื่อ sudkunlal (สูตรคูณ)
{
  print("แม่สูตรคูณของ $sudkun");
  for (int i = 1; i <= 12; i++) {
    //ลูป
    int result = sudkun * i; //คำนวณ
    print("$sudkun x $i = $result"); //แสดงผลลัพธ์
  }
}

void main() {
  stdout.write("กรุณากรอกแม่ที่ต้องการ: "); // ขอข้อมูลเข้า
  String? a = stdin.readLineSync(); //รับข้อมูลเข้า
  int sudkun = int.parse(a!); //แปลงข้อมูล
  sudkunlal(sudkun); //เรียกใช้ฟังก์ชัน
} //สิ้นสุดฟังก์ชัน
