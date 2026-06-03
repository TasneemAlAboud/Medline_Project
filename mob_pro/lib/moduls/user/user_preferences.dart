import 'package:shared_preferences/shared_preferences.dart';

class UserPreferences {
  static const String _keyToken = 'token';
  static const String _keyFirstName = 'firstName';
  static const String _keyDrName = 'DrName';
  static const String _keyImage = 'image';
  static const String _keyLastName = 'lastname';
  static const String _keyEmail = 'email';
  static const String _keyPhone = 'phone';
  static const String _keyDrPhone = 'DrPhone';

  static Future<void> setToken(String token) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyToken, token);
  }

  static Future<String?> getToken() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyToken);
  }

  static Future<void> setFirstName(String firstName) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyFirstName, firstName);
  }

  static Future<String?> getFirstName() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyFirstName);
  }

  static Future<void> setDrName(String drName) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyDrName, drName);
  }

  static Future<String?> getDrName() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyDrName);
  }

  static Future<void> setLastName(String lastname) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyLastName, lastname);
  }

  static Future<String?> getLastName() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyLastName);
  }

  static Future<void> setEmail(String email) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyEmail, email);
  }

  static Future<String?> getEmail() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyEmail);
  }

  static Future<void> setPhone(String phone) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyPhone, phone);
  }

  static Future<String?> getPhone() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyPhone);
  }

  static Future<void> setDrPhone(String drphone) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyDrPhone, drphone);
  }

  static Future<String?> getDrPhone() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyDrPhone);
  }

  static Future<void> setImage(String image) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyImage, image);
  }

  static Future<String?> getImage() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyImage);
  }
}

class LikedPharmacies {
  // Private constructor
  LikedPharmacies._privateConstructor();

  // Singleton instance
  static final LikedPharmacies instance = LikedPharmacies._privateConstructor();

  // The list to hold liked pharmacies
  List<String> likedPharmacies = [];

  // Save liked pharmacies to shared preferences
  Future<void> _saveLikedPharmacies() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('likedPharmacies', likedPharmacies);
  }

  // Load liked pharmacies from shared preferences (public method)
  Future<void> loadLikedPharmacies() async {
    final prefs = await SharedPreferences.getInstance();
    likedPharmacies = prefs.getStringList('likedPharmacies') ?? [];
  }

  // Check if a pharmacy is liked
  bool isLiked(String pharmacyId) {
    return likedPharmacies.contains(pharmacyId);
  }

  // Add a pharmacy to the liked list
  void addPharmacy(String pharmacyId) {
    likedPharmacies.add(pharmacyId);
    _saveLikedPharmacies();
  }

  // Remove a pharmacy from the liked list
  void removePharmacy(String pharmacyId) {
    likedPharmacies.remove(pharmacyId);
    _saveLikedPharmacies();
  }
}

// Future<void> getUserIdExample() async {
//   String? userId = await UserPreferences.getUserId();
//   print('User Token => => => => => => => => => : $userId');
// }
