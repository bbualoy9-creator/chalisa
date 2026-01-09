import 'dart:io';

void main() {
  int sum = 0;

  for (int i = 1; i <= 3; i++) {
    stdout.write('Score $i: ');
    String? input = stdin.readLineSync();
    int score = int.parse(input!);

    String grade;
    if (score >= 80) {
      grade = '4';
    } else if (score >= 70) {
      grade = '3';
    } else if (score >= 60) {
      grade = '2';
    } else if (score >= 50) {
      grade = '1';
    } else {
      grade = '0';
    }

    print('Grade $i: $grade');
    sum += score;
  }
}
