import 'dart:io';

void main() {
  stdout.write("Enter your name:");
  String? fname = stdin.readLineSync();

  print("Your name is $fname");
  int score = 90;
  if (score >= 80) {
    print(4);
  } else if (score >= 70) {
    print(3);
  } else if (score >= 60) {
    print(2);
  } else if (score >= 50) {
    print(1);
  } else {
    print(0);
  }
}
