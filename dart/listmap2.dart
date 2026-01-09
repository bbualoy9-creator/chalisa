import 'dart:io'; //นำเข้าไลบรารี

void main() {
  //จุดเริ่มต้น
  List<Map<String, dynamic>> student =
      []; // ประกาศตัวแปร student เป็น List (รายการ) ที่เก็บข้อมูลเป็น Map

  // รับข้อมูลนักเรียน 3 คน
  for (int i = 1; i <= 3; i++) {
    print("\n--- ข้อมูลนักเรียนคนที่ $i ---");

    stdout.write("รหัส: "); // แสดงข้อความ "รหัส:
    String? stdid = stdin.readLineSync(); // รับข้อมูล รหัส จากผู้ใช้

    stdout.write("ชื่อ-นามสกุล: "); // แสดงข้อความ "ชื่อ-นามสกุล:
    String? stdname = stdin
        .readLineSync(); // รับข้อมูลอินพุต ชื่อ-นามสกุล จากผู้ใช้

    stdout.write("แผนก: "); // แสดงข้อความ "แผนก:
    String? major = stdin.readLineSync(); // รับข้อมูล แผนก จากผู้ใช้

    student.add({
      // เพิ่ม ข้อมูล เข้าไปใน List ที่ชื่อ student
      'stdid': stdid ?? 'N/A', // ใช้ 'N/A' ถ้าข้อมูลเป็น null
      'stdname': stdname ?? 'N/A',
      'major': major ?? 'N/A',
    });
  }

  // แสดงผลข้อมูลในรูปแบบตาราง
  print("\n" + "=" * 60);
  print("=" * 60);

  // กำหนดความกว้างของคอลัมน์เพื่อให้เป็นระเบียบ
  int colStdId = 10;
  int colStdName = 25;
  int colMajor = 20;

  // ส่วนหัวของตาราง
  print(
    //หัวข้อตาราง
    "| ${'stdid'.padRight(colStdId)} | ${'stdname'.padRight(colStdName)} | ${'major'.padRight(colMajor)} |",
  );
  print("-" * 60);

  // ส่วนข้อมูล
  for (var row in student) {
    String stdid = row['stdid'] as String;
    String stdname = row['stdname'] as String;
    String major = row['major'] as String;

    print(
      //แสดงผลข้อมูล
      "| ${stdid.padRight(colStdId)} | ${stdname.padRight(colStdName)} | ${major.padRight(colMajor)} |",
    );
  }

  print("=" * 60);
}
