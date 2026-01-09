import 'dart:io';

// ฟังก์ชันหาพื้นที่สามเหลี่ยม
void Area(double base, double height) {
  double area = 0.5 * base * height;
  print("พื้นที่สามเหลี่ยม = $area");
}

void main() {
  stdout.write("กรุณากรอกฐาน: ");
  String? b = stdin.readLineSync();

  stdout.write("กรุณากรอกความสูง: ");
  String? h = stdin.readLineSync();

  double base = double.parse(b!);
  double height = double.parse(h!);

  Area(base, height);
}
