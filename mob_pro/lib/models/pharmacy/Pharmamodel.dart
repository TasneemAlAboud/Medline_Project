class Pharmamodel {
  final int id;
  final int price;
  final String name_medicine;
  final String name_company;
  final String image;
  int counter;
  bool confirm;

  Pharmamodel({
    required this.id,
    required this.price,
    required this.name_medicine,
    required this.name_company,
    required this.image,
    this.counter = 0,
    this.confirm = false,
  });

  factory Pharmamodel.fromJson(Map<String, dynamic> json) {
    return Pharmamodel(
      id: json['id'] ?? 0,
      price: json['price'] ?? 0,
      name_medicine: json['name_medicine'] ?? '',
      name_company: json['name_company'] ?? '',
      image: json['image'] ?? '',
    );
  }
}
