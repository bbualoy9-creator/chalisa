void main() {
  String str = "Somchai jaidee";

  print(str.length); //คำสั่งนับจำนวนข้อความ
  print(str.indexOf('c')); //  หาตำแหน่งของอักขระ
  print(str.substring(3)); //ตัดอักขระตามตำแหน่งที่ไม่ต้องการ
  print(str.toUpperCase());
  print(str.toLowerCase());

  String n1 = "123", n2 = "456";
  print(int.parse(n1) + int.parse(n2));
}
