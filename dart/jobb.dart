import 'dart:io';

void main() {
  for (int i = 1; i <= 3; i++) {}
  for (int i = 3; i >= 1; i--) {
    print('--------------------------------------');
    print("Triangle");
    print('--------------------------------------');
    stdout.write("base:");
    double base = double.parse(stdin.readLineSync()!);

    stdout.write("hight:");
    double hight = double.parse(stdin.readLineSync()!);

    double area = 0.5 * base * hight;

    print("Area $i = $area\n");
    print('--------------------------------------');
  }
}
