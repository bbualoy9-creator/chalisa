 /*โจทย์ที่ 1 : Function แสดงข้อความ
// ให้นักศึกษาเขียน Function ชื่อ showWelcome()
// โดยมีคุณสมบัติดังนี้
//  • ไม่รับพารามิเตอร์
//  • ไม่มีการ return ค่า
//  • แสดงข้อความ

// ===== Welcome to Dart Program ===== */
// void showWelcome() {
//   print("===== Welcome to Dart Program =====");
// }

// void main() {
//   showWelcome();
// }

// void main() {
//   showWelcome(); // เรียกใช้งานฟังก์ชัน
// }

// โจทย์ข้อที่ 2
// void showName(String name) {
//   print("Hello, $name");
// }

// void main() {
//   showName("Somsak"); // ตัวอย่างการเรียกใช้งาน โดยส่งค่า "Somsak" เข้าไป
// }

// โจทย์ข้อที่ 3
// int sum(int a, int b) {
//   return a + b;
// }

// void main() {
//   // เรียกใช้ฟังก์ชัน sum และเก็บผลลัพธ์ไว้ในตัวแปร result
//   int result = sum(10, 5);

//   // แสดงผลลัพธ์ตามรูปแบบที่โจทย์กำหนด
//   print("Sum = $result");
// }

// โจทย์ที่ 4
// int rectangleArea(int width, int height) {
//   return width * height;
// }

// void main() {
//   // สมมติให้กว้าง 10 และสูง 20
//   int area = rectangleArea(10, 20);

//   // แสดงผลลัพธ์
//   print("Rectangle Area = $area");
// }

// โจทย์ที่ 5
// void checkEvenOdd(int number) {
//   if (number % 2 == 0) {
//     print("Even Number");
//   } else {
//     print("Odd Number");
//   }
// }

// void main() {
//   // ทดสอบเรียกใช้ฟังก์ชัน
//   checkEvenOdd(10); // ผลลัพธ์: Even Number
//   checkEvenOdd(7); // ผลลัพธ์: Odd Number
// }
// --- 1. Function แสดงข้อความ ---
// import 'dart:io';

// // โจทย์ที่ 1 : Function แสดงข้อความ
// void showWelcome() {
//   print('===== Welcome to Dart Program =====');
// }

// // โจทย์ที่ 2 : Function รับค่าพารามิเตอร์
// void showName(String name) {
//   print('Hello, $name');
// }

// // โจทย์ที่ 3 : Function คำนวณผลรวม
// int sum(int a, int b) {
//   return a + b;
// }

// // โจทย์ที่ 4 : Function คำนวณพื้นที่สี่เหลี่ยม
// int rectangleArea(int width, int height) {
//   return width * height;
// }

// // โจทย์ที่ 5 : Function ตรวจสอบเลขคู่–คี่
// void checkEvenOdd(int number) {
//   if (number % 2 == 0) {
//     print('เลขคู่');
//   } else {
//     print('เลขคี่');
//   }
// }

// void main() {
//   // เรียกใช้โจทย์ที่ 1
//   showWelcome();

//   // รับชื่อผู้ใช้
//   stdout.write('ชื่อของเธอ: ');
//   String name = stdin.readLineSync()!;
//   showName(name);

//   // รับตัวเลขเพื่อหาผลรวม
//   stdout.write('เลขแรก: ');
//   int num1 = int.parse(stdin.readLineSync()!);

//   stdout.write('เลขที่จะบวก: ');
//   int num2 = int.parse(stdin.readLineSync()!);

//   int result = sum(num1, num2);
//   print('เท่ากับ = $result');

//   // รับค่าความกว้างและความสูง
//   stdout.write('ความกว้าง: ');
//   int width = int.parse(stdin.readLineSync()!);

//   stdout.write('ความสูง: ');
//   int height = int.parse(stdin.readLineSync()!);

//   int area = rectangleArea(width, height);
//   print('เท่ากับ = $area');

//   // ตรวจเลขคู่หรือคี่
//   stdout.write('เช็คเลข: ');
//   int number = int.parse(stdin.readLineSync()!);
//   checkEvenOdd(number);
// }

// สูตรคำนวณและการส่งค่ากลับเป็นข้อความ
// String calculateBMI(double weight, double heightCm) {
//   double heightM = heightCm / 100; // แปลงเซนติเมตรเป็นเมตร
//   double bmi = weight / (heightM * heightM);
  
//   if (bmi < 18.5) return "น้ำหนักน้อยเกินไป (BMI: ${bmi.toStringAsFixed(1)})";
//   if (bmi < 23.0) return "น้ำหนักปกติ (BMI: ${bmi.toStringAsFixed(1)})";
//   if (bmi < 25.0) return "น้ำหนักเกิน (BMI: ${bmi.toStringAsFixed(1)})";
//   return "โรคอ้วน (BMI: ${bmi.toStringAsFixed(1)})";
// }
// import 'dart:io';

// // ฟังก์ชันคำนวณ BMI และแปลผล
// String calculateBMI(double weight, double heightCm) {
//   // สูตร: BMI = น้ำหนัก (kg) / ส่วนสูง (m)^2
//   double heightM = heightCm / 100; 
//   double bmi = weight / (heightM * heightM);
  
//   // การใช้ toStringAsFixed(1) เพื่อให้ทศนิยมเหลือ 1 ตำแหน่ง
//   String bmiScore = bmi.toStringAsFixed(1);

//   if (bmi < 18.5) {
//     return "น้ำหนักน้อยเกินไป (BMI: $bmiScore)";
//   } else if (bmi < 23.0) {
//     return "น้ำหนักปกติ (BMI: $bmiScore)";
//   } else if (bmi < 25.0) {
//     return "น้ำหนักเกิน (BMI: $bmiScore)";
//   } else {
//     return "โรคอ้วน (BMI: $bmiScore)";
//   }
// }

// void main() {
//   print('=== โปรแกรมคำนวณดัชนีมวลกาย (BMI) ===');

//   try {
//     // รับค่าน้ำหนัก
//     stdout.write('กรุณากรอกน้ำหนัก (kg): ');
//     double weight = double.parse(stdin.readLineSync()!);

//     // รับค่าส่วนสูง
//     stdout.write('กรุณากรอกส่วนสูง (cm): ');
//     double height = double.parse(stdin.readLineSync()!);

//     // ตรวจสอบเบื้องต้นว่าค่าที่กรอกต้องมากกว่า 0
//     if (weight <= 0 || height <= 0) {
//       print('ข้อผิดพลาด: น้ำหนักและส่วนสูงต้องมากกว่า 0');
//       return;
//     }

//     // เรียกใช้ฟังก์ชันและแสดงผล
//     String result = calculateBMI(weight, height);
    
//     print('------------------------------');
//     print('ผลลัพธ์ของคุณคือ: $result');
//     print('------------------------------');

//   } catch (e) {
//     // กรณีที่ผู้ใช้พิมพ์ตัวอักษรแทนตัวเลข
//     print('ข้อผิดพลาด: กรุณากรอกเฉพาะตัวเลขเท่านั้น');
//   }
// }

// รับคะแนนแล้วคืนค่าเป็นเกรดตัวอักษร
// String getGrade(int score) {
//   if (score >= 80) return 'A';
//   if (score >= 70) return 'B';
//   if (score >= 60) return 'C';
//   if (score >= 50) return 'D';
//   return 'F';
// }
// import 'dart:io';

// // โจทย์: Function ตรวจสอบเกรด
// String getGrade(int score) {
//   if (score >= 80) return 'A';
//   if (score >= 70) return 'B';
//   if (score >= 60) return 'C';
//   if (score >= 50) return 'D';
//   return 'F';
// }

// void main() {
//   print('===== โปรแกรมระบบตัดเกรดนักเรียน =====');

//   while (true) {
//     stdout.write('\nกรุณากรอกชื่อนักเรียน : ');
//     String name = stdin.readLineSync()!;

//     stdout.write('กรุณากรอกคะแนนของ $name (0-100): ');
//     String? inputScore = stdin.readLineSync();

//     // ตรวจสอบความถูกต้องของข้อมูล
//     if (inputScore != null) {
//       int? score = int.tryParse(inputScore);

//       if (score != null && score >= 0 && score <= 100) {
//         // เรียกใช้ฟังก์ชัน getGrade
//         String grade = getGrade(score);
//         print('---------------------------');
//         print('นักเรียน: $name');
//         print('คะแนน: $score | เกรดที่ได้: $grade');
//         print('---------------------------');
//       } else {
//         print('❌ ข้อผิดพลาด: กรุณากรอกคะแนนเป็นตัวเลขระหว่าง 0-100');
//       }
//     }
//   }
// }

