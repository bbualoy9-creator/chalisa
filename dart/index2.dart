import 'dart:io'; // 6. dart:io

// 7. List, List map
// 2. data และ 3. Variable
// List ของรหัสผู้ใช้
List<int> userIDs = [101, 102, 103, 104];

// Map เก็บข้อมูลผู้ใช้ (รหัส -> ชื่อ)
Map<int, String> userNames = {101: 'Alice', 102: 'Bob', 103: 'Charlie'};

void main() {
  // 1. print
  print('--- ระบบตรวจสอบผู้ใช้ ---');

  // 6. dart:io (stdout)
  stdout.write('1. ป้อนรหัสผู้ใช้ (เช่น 102): ');

  // 6. dart:io (stdin)
  String? idInput = stdin.readLineSync(); // 3. Variable

  // 2. data (int)
  int searchID = int.tryParse(idInput ?? '0') ?? 0;

  // 4. condition -> if..else (ตรวจสอบว่า ID อยู่ใน List หรือไม่)
  if (userIDs.contains(searchID)) {
    print('✅ รหัสผู้ใช้ $searchID พบในระบบ');

    // 4. condition -> Swit..case.. (ตรวจสอบรหัสเฉพาะ)
    String role;
    switch (searchID) {
      case 101:
        role = 'Admin';
        break;
      case 102:
        role = 'Manager';
        break;
      default:
        role = 'Member';
    }
    print('2. บทบาทของรหัส $searchID คือ: $role');
  } else {
    print('❌ รหัสผู้ใช้ $searchID ไม่พบในระบบ');
  }

  // ---------------------- 5. Loop ----------------------

  // 5. Loop -> for (วนซ้ำแสดงชื่อผู้ใช้จาก Map)
  print('\n3. รายชื่อผู้ใช้ที่ลงทะเบียนใน Map:');
  for (int id in userNames.keys) {
    // 7. List map
    String name = userNames[id]!;
    print('  - ID $id: $name');
  }

  // 5. Loop -> while (นับจำนวน ID ที่พบใน List)
  int index = 0;
  int foundCount = 0;
  stdout.write('4. กำลังนับ ID ใน List... ');
  while (index < userIDs.length) {
    if (userIDs[index] > 100) {
      // เงื่อนไขง่ายๆ
      foundCount++;
    }
    index++;
  }
  print('พบ ID ที่ตรงตามเงื่อนไข: $foundCount รายการ');

  print('--- จบโปรแกรม ---');
}
