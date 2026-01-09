import 'dart:io';

void main() {
  for (int r = 1; r <= 3; r++) {
    stdout.write("sudkun$r:");
    String? sk = stdin.readLineSync();
    int sudkun = int.parse("$sk");
    for (int i = 1; i <= 12; i++) {
      int sum = sudkun * i;
      print("$sudkun x$i = $sum");
    }
  }
}
