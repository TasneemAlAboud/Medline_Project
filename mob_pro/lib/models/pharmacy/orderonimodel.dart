class Orderonimodel {
  final String Bill_ID;
  final String PhName;
  final String DrName;
  final String DrPhone;
  final String image_ph;
  final String Governorate_name_Ph;
  final String Area_name_ph;
  final String street_name;
  final String Governorate_name_Ph_u;
  final String Area_name_ph_u;
  final String street_name_u;
  final String image_rasheta;
  final String PhPhone;
  final List<Medicine> medicines;
  final List<String> quantety_request;

  int total_price;
  bool isExpand;
  final String pin;
  bool confirm;

  Orderonimodel({
    required this.Bill_ID,
    required this.PhName,
    required this.DrName,
    required this.DrPhone,
    required this.image_ph,
    required this.Governorate_name_Ph,
    required this.Area_name_ph,
    required this.street_name,
    required this.Governorate_name_Ph_u,
    required this.Area_name_ph_u,
    required this.street_name_u,
    required this.image_rasheta,
    required this.PhPhone,
    required this.medicines,
    required this.quantety_request,
    this.total_price = 0,
    this.isExpand = false,
    required this.pin,
    this.confirm = false,
  }) {
    calculateTotalPrice();
  }

  void calculateTotalPrice() {
    total_price = 0;
    for (int i = 0; i < medicines.length; i++) {
      int quantity = int.tryParse(quantety_request[i]) ?? 0;
      double price = double.tryParse(medicines[i].price) ?? 0.0;
      total_price += (quantity * price).toInt();
    }
    total_price += (total_price * 0.10).toInt(); // Add 10% to total price
  }

  factory Orderonimodel.fromJson(Map<String, dynamic> json) {
    if ((json['data']['medicine'] as List).isEmpty &&
        (json['data']['rasheta user'] as List).isEmpty) {
      return Orderonimodel(
        Bill_ID: '',
        PhName: '',
        image_ph: '',
        PhPhone: '',
        Governorate_name_Ph: '',
        Area_name_ph: '',
        street_name: '',
        Governorate_name_Ph_u: '',
        Area_name_ph_u: '',
        street_name_u: '',
        image_rasheta: '',
        medicines: [],
        quantety_request: [],
        pin: '',
        DrName: '',
        DrPhone: '',
      );
    }

    return Orderonimodel(
      Bill_ID: json['Bill ID']?.toString() ?? '',
      image_ph: json['info pharma '] != null &&
              (json['info pharma '] as List).isNotEmpty
          ? json['info pharma '][0]['image']?.toString() ?? ''
          : '',
      PhName: json['info pharma '] != null &&
              (json['info pharma '] as List).isNotEmpty
          ? json['info pharma '][0]['PhName']?.toString() ?? ''
          : '',
      PhPhone: json['info pharma '] != null &&
              (json['info pharma '] as List).isNotEmpty
          ? json['info pharma '][0]['PhPhone']?.toString() ?? ''
          : '',
      DrName: json['info driver '] != null &&
              (json['info driver '] as List).isNotEmpty
          ? json['info driver '][0]['DrName']?.toString() ?? ''
          : '',
      DrPhone: json['info driver '] != null &&
              (json['info driver '] as List).isNotEmpty
          ? json['info driver '][0]['DrPhone']?.toString() ?? ''
          : '',
      Governorate_name_Ph: json['data'] != null &&
              json['data']['Address pharma'] != null &&
              (json['data']['Address pharma'] as List).isNotEmpty
          ? json['data']['Address pharma'][0]['Governorate_name']?.toString() ??
              ''
          : '',
      Area_name_ph: json['data'] != null &&
              json['data']['Address pharma'] != null &&
              (json['data']['Address pharma'] as List).isNotEmpty
          ? json['data']['Address pharma'][0]['Area_name']?.toString() ?? ''
          : '',
      street_name: json['data'] != null &&
              json['data']['Address pharma'] != null &&
              (json['data']['Address pharma'] as List).isNotEmpty
          ? json['data']['Address pharma'][0]['street_name']?.toString() ?? ''
          : '',
      ///////////////////////////////////////////////////////////

      Governorate_name_Ph_u: json['data'] != null &&
              json['data']['Address user'] != null &&
              (json['data']['Address user'] as List).isNotEmpty
          ? json['data']['Address user'][0]['Governorate_name']?.toString() ??
              ''
          : '',
      Area_name_ph_u: json['data'] != null &&
              json['data']['Address user'] != null &&
              (json['data']['Address user'] as List).isNotEmpty
          ? json['data']['Address user'][0]['Area_name']?.toString() ?? ''
          : '',
      street_name_u: json['data'] != null &&
              json['data']['Address user'] != null &&
              (json['data']['Address user'] as List).isNotEmpty
          ? json['data']['Address user'][0]['street_name']?.toString() ?? ''
          : '',

      image_rasheta: json['data'] != null &&
              json['data']['rasheta user'] != null &&
              (json['data']['rasheta user'] as List).isNotEmpty
          ? json['data']['rasheta user'][0]['image_rasheta']?.toString() ?? ''
          : '',
      medicines: json['data'] != null &&
              json['data']['medicine'] != null &&
              (json['data']['medicine'] as List).isNotEmpty
          ? (json['data']['medicine'] as List)
              .map((item) => Medicine.fromJson(item))
              .toList()
          : [],
      quantety_request:
          json['quantety_request'] != null && json['quantety_request'] is List
              ? (json['quantety_request'] as List)
                  .map((quantity) => quantity.toString())
                  .toList()
              : [],
      pin: json['pin  ']?.toString() ?? '',
    );
  }
}

class Medicine {
  final String price;
  final String name_medicine;
  final String image;

  Medicine({
    required this.price,
    required this.name_medicine,
    required this.image,
  });

  factory Medicine.fromJson(Map<String, dynamic> json) {
    return Medicine(
      price: json['price']?.toString() ?? '0',
      name_medicine: json['name_medicine']?.toString() ?? '',
      image: json['image']?.toString() ?? '',
    );
  }
}
