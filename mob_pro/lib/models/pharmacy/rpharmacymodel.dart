class rpharmacymodel {
  final String id;
  final String PhName;
  final String image;
  final String Governorate_name;
  final String Area_name;
  final String street_name;
  final String PhPhone;
  final String favoret;

  rpharmacymodel(
      {this.id = '',
      this.PhName = '',
      this.image = '',
      this.Governorate_name = '',
      this.Area_name = '',
      this.street_name = '',
      this.PhPhone = '',
      this.favoret = ''});

  factory rpharmacymodel.fromJson(Map<String, dynamic> json) {
    return rpharmacymodel(
      id: json['pharmacy']['id']?.toString() ?? '',
      PhName: json['pharmacy']['PhName'] ?? '',
      image: json['pharmacy']['image'] ?? '',
      Governorate_name: json['pharmacy']['Governorate_name'] ?? '',
      Area_name: json['pharmacy']['Area_name'] ?? '',
      street_name: json['pharmacy']['street_name'] ?? '',
      PhPhone: json['pharmacy']['PhPhone']?.toString() ?? '',
      favoret: json['pharmacy']['favoret'] ?? '',
    );
  }
}
