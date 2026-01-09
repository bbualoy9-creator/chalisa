import 'dart:io'; //นำเข้าไลบรารี

// 3. Variable: กำหนดค่าคงที่ (const) และราคาพื้นฐาน
const double SIZE_UPGRADE_COST = 10.0; // ค่าอัพเกรดจาก S เป็น L

void main() {
  // 2. Data: กำหนด List เพื่อเก็บเมนูและราคาเริ่มต้น
  // ใช้ List ของ Map เพื่อเก็บข้อมูลเมนู
  List<Map<String, dynamic>> menu = [
    //ชื่อเมนู
    {'name': 'Latte', 'price': 65.0, 'isHot': true},
    {'name': 'Matcha', 'price': 70.0, 'isHot': false},
    {'name': 'Americano', 'price': 60.0, 'isHot': true},
  ];

  // 2. Data & 3. Variable: ตัวแปรสำหรับเก็บคำสั่งซื้อและราคารวม
  List<Map<String, dynamic>> orders = [];
  double subTotal = 0.0;

  // 6. dart:io (stdout, stdin) & 1. print: แสดงเมนู
  print('\n--- ระบบสั่งเครื่องดื่ม ---');
  print(' เมนู :');

  // 5. Loop (for-in): แสดงรายการเมนู
  int menuIndex =
      1; //กำหนดตัวแปร menuIndex ให้มีค่าเริ่มต้นเป็น 1 สำหรับใช้นับลำดับเมนู
  for (var item in menu) {
    //เริ่มลูป for-in
    print(
      '${menuIndex++}. ${item['name']} (${item['price'].toStringAsFixed(2)} บาท)', //พิมพ์รายการเมนู: แสดงลำดับ
    );
  }

  // 6. dart:io (stdout, stdin): รับข้อมูลสั่งซื้อ
  stdout.write(
    '\n กดหมายเลขเมนูที่ต้องการสั่ง (1-${menu.length}): ',
  ); //แสดงข้อความพร้อมรอรับข้อมูล
  int selectedIndex =
      int.tryParse(stdin.readLineSync() ?? '0') ?? 0; //รับข้อมูลจากผู้ใช้

  // 4. condition (if..else..): ตรวจสอบการเลือกเมนู
  if (selectedIndex >= 1 && selectedIndex <= menu.length) {
    //เริ่มเงื่อนไข if
    var selectedItem = menu[selectedIndex - 1]; //เข้าถึงข้อมูลเมนู

    // 3. Variable: สร้างตัวแปรสำหรับคำสั่งซื้อ
    String itemName = selectedItem['name']; //ดึงชื่อเมนูจาก selectedItem
    double itemPrice =
        selectedItem['price']; //ดึงราคาเริ่มต้นจาก selectedItem และเก็บไว้ใน itemPrice

    // 6. dart:io (stdout, stdin): รับขนาด
    stdout.write('ต้องการขนาดไหน (S/L): '); //แสดงข้อความพร้อมรอรับข้อมูลขนาด
    String? sizeInput = stdin.readLineSync()?.toUpperCase(); //รับข้อมูลขนาด

    // 4. condition (if..else..): ปรับราคาตามขนาด
    if (sizeInput == 'L') {
      //เริ่มเงื่อนไข if
      itemPrice += SIZE_UPGRADE_COST; //เพิ่มราคา
      print(
        'อัพเกรดเป็นขนาด L (+${SIZE_UPGRADE_COST.toStringAsFixed(2)} บาท)',
      ); //แสดงข้อความแจ้งการปรับราคา
    } else {
      sizeInput = 'S'; // กำหนดให้เป็น S หากไม่ได้ป้อน L
    }

    // 6. dart:io (stdout, stdin): รับจำนวน
    stdout.write('จำนวนแก้วที่ต้องการ: '); //แสดงข้อความรับจำนวนแก้ว
    int quantity =
        int.tryParse(stdin.readLineSync() ?? '1') ?? 1; //รับข้อมูลจำนวนแก้ว

    // เพิ่มรายการสั่งซื้อใหม่
    orders.add({
      'name': itemName, //ชื่อ
      'price': selectedItem['price'], // เก็บราคาเริ่มต้น
      'finalPrice': itemPrice, // ราคาที่ปรับขนาดแล้ว
      'size': sizeInput, //ขนาด
      'quantity': quantity, //จำนวน
    });
  } else {
    print(' หมายเลขเมนูไม่ถูกต้อง');
  }
  // 7. List, List map: คำนวณราคารวมของแต่ละรายการสั่งซื้อ
  // สร้าง List ใหม่ที่มีการเพิ่ม 'orderTotal' เข้าไป
  List<Map<String, dynamic>> processedOrders = orders.map((order) {
    double total = order['finalPrice'] * order['quantity'];
    subTotal += total; // คำนวณ SubTotal ไปพร้อมกัน
    return {...order, 'orderTotal': total};
  }).toList();

  double grandTotal = subTotal; //คำนวณราคา

  // 1. print: แสดงใบเสร็จ
  print('\n======================================');
  print(' ใบเสร็จรับเงิน');

  // 5. Loop (while): แสดงรายการที่ถูกประมวลผลแล้ว
  int i = 0;
  while (i < processedOrders.length) {
    var item = processedOrders[i];
    print(
      '- ${item['name']} (${item['size']}) x ${item['quantity']} = ${item['orderTotal'].toStringAsFixed(2)} บาท',
    );
    i++;
  }

  print('--------------------------------------');
  print('ยอดรวมสินค้า: ${subTotal.toStringAsFixed(2)} บาท');
  print('======================================');

  // 4. condition (Switch..case..)
  String paymentMethod = 'QR';
  switch (paymentMethod) {
    case 'Cash':
      print('เงินสด');
      break;
    case 'QR':
      print(' สแกน QR Code ');
  }
}
