import 'dart:io'; // นำเข้าไลบรารี

void main() {
  // 📚 ประกาศตัวแปร List ของ Map เพื่อเก็บข้อมูลนักเรียน
  List<Map<String, dynamic>> students = [
    {'stdid': 1, 'stdname': 'นาย ก', 'major': 'it'},
    {'stdid': 2, 'stdname': 'นาย ข', 'major': 'com'},
    {'stdid': 3, 'stdname': 'นาย ค', 'major': 'account'},
  ];

  // 📝 ส่วนรับค่าจากผู้ใช้
  print("\n--- เพิ่มข้อมูลนักเรียนใหม่ ---");

  // 1. รับค่ารหัสนักเรียน (stdid)
  stdout.write("ป้อนรหัส (ตัวเลข): ");
  String? stdidInput = stdin.readLineSync(); // รับค่าเป็น String

  // 2. รับค่าชื่อนักเรียน (stdname)
  stdout.write("ป้อนชื่อ: ");
  String? stdnameInput = stdin.readLineSync();

  // 3. รับค่าแผนก (major)
  stdout.write("ป้อนแผนก: ");
  String? majorInput = stdin.readLineSync();

  // ⚙️ ตรวจสอบและเพิ่มข้อมูล
  if (stdidInput != null && stdnameInput != null && majorInput != null) {
    try {
      // แปลงรหัสจาก String เป็น int
      int newStdid = int.parse(stdidInput);

      // สร้าง Map ข้อมูลนักเรียนใหม่
      Map<String, dynamic> newStudent = {
        'stdid': newStdid,
        'stdname': stdnameInput,
        'major': majorInput
            .toLowerCase(), // แปลงเป็นตัวพิมพ์เล็กเพื่อความสม่ำเสมอ
      };

      // เพิ่มข้อมูลนักเรียนใหม่เข้าไปใน List
      students.add(newStudent);
      print("✅ เพิ่มข้อมูลสำเร็จ!");
    } catch (e) {
      // ดักจับข้อผิดพลาดหากป้อนรหัสที่ไม่ใช่ตัวเลข
      print("❌ เกิดข้อผิดพลาด: รหัส (stdid) ต้องเป็นตัวเลขเท่านั้น!");
    }
  } else {
    print("❌ การป้อนข้อมูลไม่สมบูรณ์ กรุณาลองใหม่");
  }

  // --- แสดงผลข้อมูลทั้งหมด ---
  print("\n--- รายการนักเรียนทั้งหมด ---");
  for (var row in students) {
    print(
      "รหัส: ${row['stdid']} ชื่อ: ${row['stdname']} แผนก: ${row['major']}",
    );
  }
}
