import 'dart:io'; //นำเข้าไลบรารี

// 3. Variable: กำหนดค่าคงที่ (const/final)
const int PASS_SCORE = 50;
const double WEIGHT_FACTOR = 0.95;

void main() {
  // 2. Data: กำหนด List เพื่อเก็บข้อมูลนักเรียน
  List<Map<String, dynamic>> studentData =
      []; //กำหนดตัวแปร ชื่อ studentData เป็นชนิด List โดยแต่ละสมาชิกใน List จะเป็น Map

  // 6. dart:io (stdout, stdin)
  stdout.write('กรุณาป้อนจำนวนนักเรียนที่ต้องการบันทึก: ');
  // รับข้อมูลจากผู้ใช้
  var inputCount = stdin.readLineSync();

  // 2. Data & 3. Variable: แปลงค่าที่รับเข้ามาเป็นตัวเลข
  int numStudents;
  try {
    numStudents = int.parse(
      inputCount ?? '0',
    ); // ใช้ '0' เป็นค่าเริ่มต้นหาก inputCount เป็น null
  } catch (e) {
    // 1. print: แสดงข้อผิดพลาด
    print(' จำนวนที่ป้อนไม่ถูกต้อง ใช้ค่าเริ่มต้นเป็น 2');
    numStudents = 2;
  }

  // 5. Loop (for): วนซ้ำตามจำนวนนักเรียน
  for (int i = 0; i < numStudents; i++) {
    stdout.write('\n> บันทึกนักเรียนคนที่ ${i + 1}:\n');
    stdout.write('ชื่อนักเรียน: ');
    String? name = stdin.readLineSync();

    stdout.write('คะแนนสอบ (เต็ม 100): ');
    String? scoreInput = stdin.readLineSync();

    double score = 0.0;
    try {
      score = double.parse(scoreInput ?? '0');
    } catch (e) {
      print('คะแนนไม่ถูกต้อง, กำหนดเป็น 0');
    }

    // 4. condition (if..else..): ตรวจสอบสถานะการสอบผ่าน
    String status;
    if (score >= PASS_SCORE) {
      status = 'PASS';
    } else {
      status = 'FAIL';
    }

    // เพิ่มข้อมูลนักเรียนลงใน List
    studentData.add({
      'name': name, //ชื่อ
      'score': score, //คะแนน
      'status': status, //สถานะ
    });
  }

  // --- การประมวลผลและการแสดงผลลัพธ์ ---
  print('\n======================================');
  print(' ผลลัพธ์การสอบ');

  // 7. List, List map: ใช้ map เพื่อคำนวณคะแนนและให้เกรด
  List<Map<String, dynamic>> finalResults = studentData.map((student) {
    // 3. Variable: คำนวณคะแนน
    double adjustedScore = student['score'] * WEIGHT_FACTOR;

    // 4. condition (switch..case..): ให้เกรดตามคะแนน
    String grade;
    if (adjustedScore >= 80) {
      grade = 'A';
    } else if (adjustedScore >= 70) {
      grade = 'B';
    } else if (adjustedScore >= 60) {
      grade = 'C';
    } else {
      grade = 'F';
    }

    return {
      //คืนค่า เป็น Map
      'ชื่อ': student['name'], //เก็บชื่อนักเรียน
      'คะแนน': student['score'].toStringAsFixed(2), //เก็บคะแนน
      'สถานะ': student['status'], //เก็บสถานะการสอบ (PASS/FAIL)
      'เกรด': grade, //เก็บเกรด
    };
  }).toList();

  // 5. Loop (for-in): แสดงผลลัพธ์ที่ map แล้ว
  for (var result in finalResults) {
    //เริ่ม ลูป
    // 1. print: แสดงผลลัพธ์
    print('--------------------------------------');
    print(
      'ชื่อ: ${result['ชื่อ']} | คะแนน: ${result['คะแนน']} | เกรด: ${result['เกรด']} | สถานะ: ${result['สถานะ']}',
    );
  }

  // 4. condition  switch-case
  String overallResult = //ประกาศตัวแปร ชนิด String ชื่อ overallResult
  finalResults.isNotEmpty && finalResults.every((r) => r['เกรด'] != 'F')
      ? 'Excellent' //ถ้าเงื่อนไขรวมเป็นจริง กำหนดให้ overallResult เป็น Excellent
      : 'Needs Improvement'; //ถ้าเงื่อนไขรวมเป็นเท็จ กำหนดให้ overallResult เป็น Needs Improvement

  switch (overallResult) {
    //เริ่ม คำสั่ง switch โดยตรวจสอบค่าของตัวแปร overallResult
    case 'Excellent':
      print('\n สรุป: ผลการเรียนดีโคตรๆ');
      break; //หยุด การทำงานของ switch เพื่อไม่ให้โค้ดไหลไปบรรทัดอื่น
    default:
      print('\n สรุป: ยังแย่อยู่น้าาาาา.');
  }
}

