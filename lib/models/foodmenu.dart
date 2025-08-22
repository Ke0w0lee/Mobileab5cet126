// === ไฟล์ lib/models/foodmenu.dart ===

// 1. สร้าง Enum สำหรับประเภทอาหาร (FoodType)
enum FoodType {
  steak(ty: "สเต็ก"),
  fastfood(ty: "ฟาสต์ฟู้ด"),
  noodle(ty: "ก๋วยเตี๋ยว"),
  healthy(ty: "สุขภาพ"),
  soup(ty: "ต้ม");

  const FoodType({required this.ty});
  final String ty;
}

// 2. แก้ไข Enum Foodpic ให้มีชื่อรูปภาพ (namefood)
enum Foodpic {
  menu1(namefood: "สุกี้", image: "assets/images/1.png"),
  menu2(namefood: "สลัดรวม", image: "assets/images/2.png"),
  menu3(namefood: "สเต็กหมู", image: "assets/images/3.png"),
  menu4(namefood: "สเต็กเนื้อ", image: "assets/images/4.png"),
  menu5(namefood: "แฮมเบอร์เกอร์", image: "assets/images/5.png"),
  menu6(namefood: "พิซซ่า", image: "assets/images/6.png"),
  menu7(namefood: "ก๋วยเตี๋ยว", image: "assets/images/7.png");

  // เพิ่ม property และ constructor ใหม่
  const Foodpic({required this.image, required this.namefood});
  final String image;
  final String namefood;
}

// 3. แก้ไข Class FoodMenu ให้ใช้ FoodType
class FoodMenu {
  String name;
  String type;
  String component;
  int price;
  Foodpic foodpic;
  FoodType foodType; // เพิ่ม property นี้เข้ามา

  FoodMenu({
    required this.name,
    required this.type,
    required this.component,
    required this.price,
    required this.foodpic,
    required this.foodType, // เพิ่ม required ใน constructor
  });
}

// 4. อัปเดต List emp ให้มีข้อมูล foodType
List<FoodMenu> emp = [
  FoodMenu(name: "สเต็กหมู", type: "สเต็ก", component: "สะโพกหมู, เรดโอ๊ค", price: 299, foodpic: Foodpic.menu3, foodType: FoodType.steak),
  FoodMenu(name: "สเต็กเนื้อ", type: "สเต็ก", component: "สันคอวัว, ไข่ดาว", price: 389, foodpic: Foodpic.menu4, foodType: FoodType.steak),
  FoodMenu(name: "แฮมเบอร์เกอร์", type: "ฟาสต์ฟู้ด", component: "ขนมปัง, หมูบด, ชีส", price: 189, foodpic: Foodpic.menu5, foodType: FoodType.fastfood),
  FoodMenu(name: "พิซซ่า", type: "ฟาสต์ฟู้ด", component: "แป้งพิซซ่า, เบคอน", price: 139, foodpic: Foodpic.menu6, foodType: FoodType.fastfood),
  FoodMenu(name: "ก๋วยเตี๋ยวต้มยำ", type: "ก๋วยเตี๋ยว", component: "เส้นอุด้ง, ไข่ต้ม", price: 88, foodpic: Foodpic.menu7, foodType: FoodType.noodle),
  FoodMenu(name: "สลัดผัก", type: "สุขภาพ", component: "แครอท, มะเขือเทศ", price: 159, foodpic: Foodpic.menu2, foodType: FoodType.healthy),
  FoodMenu(name: "สุกี้ผักรวม", type: "ต้ม", component: "ไข่ไก่, เกี๊ยวกุ้ง", price: 299, foodpic: Foodpic.menu1, foodType: FoodType.soup),
];