void main() {
  // ข้อที่ 1: เรียกใช้ฟังก์ชันแสดงข้อความต้อนรับ
  showWelcome();

  // ข้อที่ 2: เรียกใช้ฟังก์ชันรับชื่อ
  showName("Zom");

  // ข้อที่ 3: เรียกใช้ฟังก์ชันบวกเลขและแสดงผล
  int resultSum = sum(10, 50);
  print("Sum = $resultSum");

  // ข้อที่ 4: เรียกใช้ฟังก์ชันคำนวณพื้นที่สี่เหลี่ยม
  int area = rectangleArea(10, 10);
  print("Rectangle Area = $area");

  // ข้อที่ 5: เรียกใช้ฟังก์ชันตรวจสอบเลขคู่-คี่
  checkEvenOdd(10);
  checkEvenOdd(11);
}

// โจทย์ที่ 1: Function ไม่รับค่าและไม่ส่งคืนค่า
void showWelcome() {
  print("===== Welcome to Dart Program =====");
}

// โจทย์ที่ 2: Function รับค่าพารามิเตอร์ (String)
void showName(String name) {
  print("Hello, $name");
}

// โจทย์ที่ 3: Function คำนวณผลรวม (return int)
int sum(int a, int b) {
  return a + b;
}

// โจทย์ที่ 4: Function คำนวณพื้นที่สี่เหลี่ยม
int rectangleArea(int width, int height) {
  return width * height;
}

//-- โจทย์ที่ 5: Function ตรวจสอบเลขคู่–คี่
void checkEvenOdd(int number) {
  if (number % 2 == 0) {
    print("Even Number");
  } else {
    print("Odd Number");
  }
}
