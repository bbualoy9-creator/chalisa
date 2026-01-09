import 'dart:io'; // (Input/Output)

List<String> productNames = ['Laptop', 'Mouse', 'Keyboard', 'Monitor'];

// 7. List map (Map)
Map<String, int> inventory = {
  'Laptop': 10,
  'Mouse': 50,
  'Keyboard': 35,
  'Monitor': 15,
};

void main() {
  // 1. print
  print('--- ระบบจัดการคลังสินค้า (Dart Inventory Manager) ---');

  // ---------------------- 6. dart:io (Input) ----------------------
  stdout.write('ป้อนชื่อสินค้าที่ต้องการตรวจสอบ (เช่น Laptop): ');
  String? searchProduct = stdin.readLineSync(); // 3. Variable

  // ---------------------- 4. condition -> if..else ----------------------
  if (searchProduct == null || searchProduct.trim().isEmpty) {
    print('❌ ไม่ได้ระบุชื่อสินค้า ใช้ค่าเริ่มต้น: Monitor');
    searchProduct = 'Monitor';
  } else {
    // แปลงให้เป็นรูปแบบที่ถูกต้อง
    searchProduct = searchProduct.trim();
  }

  // ---------------------- 4. condition -> Swit..case.. ----------------------
  int stock = inventory[searchProduct] ?? -1; // 7. List map

  switch (stock) {
    case -1:
      print('⚠️ สินค้า "$searchProduct" ไม่อยู่ในรายการสินค้าหลัก');
      break;
    case 0:
      print('🔴 สินค้า "$searchProduct" หมดสต็อก!');
      break;
    case int amount when amount > 0 && amount <= 10: // 2. data (int)
      print('🟡 สินค้า "$searchProduct" เหลือ $stock ชิ้น (ใกล้หมดแล้ว!)');
      break;
    default:
      print('🟢 สินค้า "$searchProduct" เหลือ $stock ชิ้น (สต็อกปกติ)');
  }

  print('\n--- สรุปยอดสินค้าที่เหลือ (5. Loop) ---');

  // ---------------------- 5. Loop -> for ----------------------
  for (String name in productNames) {
    // for-in loop
    int amount = inventory[name] ?? 0;
    print('- $name: $amount ชิ้น');
  }

  // ---------------------- 5. Loop -> while ----------------------
  int reviewCount = 0;
  stdout.write('\nกำลังประมวลผลการตรวจสอบ... ');
  while (reviewCount < productNames.length) {
    // 3. Variable และ 2. data
    String currentProduct = productNames[reviewCount];
    stdout.write('.');
    reviewCount++;
    // ทำงานบางอย่าง เช่น จำลองการตรวจสอบคุณภาพ
  }
  print(' เสร็จสมบูรณ์!');

  print('\n--- จบระบบ ---');
}
