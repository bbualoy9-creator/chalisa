import 'dart:io';

void main() {
  List<Map<String, dynamic>> student =
      []; //ประกาศตัวแปร student เป็น List (รายการ) ที่เก็บข้อมูลเป็น Map
  for (int i = 1; i <= 3; i++) {
    //std=['id':101,'stdname':'somchai'];
    //เริ่มต้นลูป for เพื่อทำซ้ำคำสั่งภายในวงเล็บปีกกา 3 ครั้ง
    stdout.write("รหัส:"); //แสดงข้อความ "รหัส:
    String? stdid = stdin.readLineSync(); //รับข้อมูล รหัส จากผู้ใช้

    stdout.write("ชื่อ-นามสกุล: "); //แสดงข้อความ "ชื่อ-นามสกุล
    String? stdname = stdin
        .readLineSync(); //รับข้อมูลอินพุต ชื่อ-นามสกุล จากผู้ใช้

    stdout.write("แผนก: "); //แสดงข้อความ "แผนก
    String? major = stdin.readLineSync(); //รับข้อมูล แผนก จากผู้ใช้

    student.add({
      //เพิ่ม ข้อมูล เข้าไปใน List ที่ชื่อ student
      'stdid': stdid, //
      'stdname': stdname,
      'major': major,
    });

    for (var row in student) {
      //เริ่มต้นลูป
      print(
        "รหัสนักศีกษา: ${row['stdid']} ชื่อ: ${row['stdname']} แผนก: ${row['major']}",
      ); //แสดงผลข้อมูลนักเรียน
    }
  }
}
