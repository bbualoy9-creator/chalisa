import 'dart:io';

void main() {
  int sum = 0;
  for (int i = 1; i <= 5; i++) {
    stdout.write('Score $i: ');
    String? input = stdin.readLineSync();
    int score = int.parse(input!);
    sum += score;
  }
  double avg = sum / 5;
  print('============');
  print('Sum: $sum');
  print('============');
  print('Avg: $avg');
}
