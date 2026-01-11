class ar {
  static int _autoId = 0;

  final int id;
  String name;
  String color;
  String brand;
  int numberofcar;
  bool rented;
  int price;
  int fual;
  int topspeed;

  String mainImage;
  String sideImage;
  String interiorImage;
  String backImage;

  ar({
    required this.name,
    required this.color,
    required this.brand,
    required this.numberofcar,
    required this.rented,
    required this.price,
    required this.fual,
    required this.topspeed,
    required this.mainImage,
    required this.sideImage,
    required this.interiorImage,
    required this.backImage,
  }) : id = ++_autoId;
}

// LIST لتخزين السيارات
List<ar> carsList = [];
