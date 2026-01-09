import 'dart:io';

// 1. ฟังก์ชันสำหรับการบวก
void add(double num1, double num2) {
  double result = num1 + num2;
  print("$num1 + $num2 = $result"); // แสดงผลลัพธ์ภายในฟังก์ชัน
}

// 2. ฟังก์ชันสำหรับการลบ
void subtract(double num1, double num2) {
  double result = num1 - num2;
  print("$num1 - $num2 = $result"); // แสดงผลลัพธ์ภายในฟังก์ชัน
}

// 3. ฟังก์ชันสำหรับการคูณ
void multiply(double num1, double num2) {
  double result = num1 * num2;
  print("$num1 x $num2 = $result"); // แสดงผลลัพธ์ภายในฟังก์ชัน
}

// 4. ฟังก์ชันสำหรับการหาร
void divide(double num1, double num2) {
  // ตรวจสอบการหารด้วยศูนย์
  if (num2 == 0) {
    print("Error: Cannot divide by zero (ไม่สามารถหารด้วยศูนย์ได้)");
    return; // จบการทำงานของฟังก์ชันทันทีหากหารด้วยศูนย์
  }
  double result = num1 / num2;
  print("$num1 / $num2 = $result"); // แสดงผลลัพธ์ภายในฟังก์ชัน
}

// ฟังก์ชันสำหรับรับค่าตัวเลขพร้อมการตรวจสอบ
double getNumber(String prompt) {
  while (true) {
    stdout.write("$prompt : ");
    String? input = stdin.readLineSync();
    double? parsedNum = double.tryParse(input ?? '');

    if (parsedNum != null) {
      return parsedNum;
    }
    print("ป้อนข้อมูล $prompt ไม่ถูกต้อง กรุณาป้อนเป็นตัวเลขเท่านั้น");
  }
}

// ฟังก์ชันหลักที่จัดการการทำงานทั้งหมด
void main() {
  print("====================");
  print("โปรแกรมเครื่องคิดเลข ");
  print("====================");
  print("1. บวก");
  print("2. ลบ");
  print("3. คูณ");
  print("4. หาร");
  print("====================");

  // 1. รับค่าการเลือกฟังก์ชัน
  String? choice;
  while (true) {
    stdout.write("กรุณาเลือกฟังค์ชัน 1-4 : ");
    choice = stdin.readLineSync();
    if (choice != null && ['1', '2', '3', '4'].contains(choice)) {
      break;
    } else {
      print("เลือกไม่ถูกต้อง กรุณาเลือกตัวเลขระหว่าง 1 ถึง 4");
    }
  }

  // 2. รับค่าตัวเลขสองตัว
  double num1 = getNumber("num1");
  double num2 = getNumber("num2");

  // 3. ประมวลผลและแสดงผลลัพธ์
  print("====================");
  stdout.write("Ans : ");

  switch (choice) {
    case '1':
      add(num1, num2);
      break;
    case '2':
      subtract(num1, num2);
      break;
    case '3':
      multiply(num1, num2);
      break;
    case '4':
      divide(num1, num2);
      break;
  }
  print("====================");
}
