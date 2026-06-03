class Pharmacymodel {
  final String id;
  final String PhName;
  final String image;
  final String Area_name;
  final String PhPhone;

  Pharmacymodel({
    required this.id,
    this.PhName = '',
    this.image = '',
    this.Area_name = '',
    this.PhPhone = '',
  });

  factory Pharmacymodel.fromJson(Map<String, dynamic> json) {
    return Pharmacymodel(
      id: json['id']?.toString() ?? '',
      PhName: json['PhName'] ?? '',
      image: json['image'] ?? '',
      Area_name: json['Area_name'] ?? '',
      PhPhone: json['PhPhone']?.toString() ?? '',
    );
  }
}
