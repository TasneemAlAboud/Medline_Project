class spharmacymodel {
  final String id;
  final String PhName;
  final String image;
  final String Governorate_name;
  final String Area_name;
  final String street_name;
  final String PhPhone;

  spharmacymodel({
    required this.id,
    this.PhName = '',
    this.image = '',
    this.Governorate_name = '',
    this.Area_name = '',
    this.street_name = '',
    this.PhPhone = '',
  });

  factory spharmacymodel.fromJson(Map<String, dynamic> json) {
    return spharmacymodel(
      id: json['id']?.toString() ?? '',
      PhName: json['PhName'] ?? '',
      image: json['image'] ?? '',
      Governorate_name: json['Governorate_name'] ?? '',
      Area_name: json['Area_name'] ?? '',
      street_name: json['street_name'] ?? '',
      PhPhone: json['PhPhone']?.toString() ?? '',
    );
  }
}
