import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/api_service.dart';

class UserProvider extends ChangeNotifier {
  final ApiService api = ApiService();

  List<User> users = [];
  bool isLoading = false;
  String? error;

  Future<void> fetchUsers() async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      final response = await api.get('/users');
      print('Raw Data: ${response.data}'); // Tampilkan data mentah ke terminal
      users = (response.data as List).map((e) => User.fromJson(e)).toList();
    } catch (e) {
      error = e.toString();
    }

    isLoading = false;
    notifyListeners();
  }

  Future<void> addUser(String name, String email) async {
    try {
      final response = await api.post('/users', {"name": name, "email": email});
      
      // JSONPlaceholder tidak benar-benar menyimpan data di server, 
      // jadi kita tangkap responsenya dan tambahkan secara lokal ke list
      final newUser = User.fromJson(response.data);
      users.add(newUser); 
      
      notifyListeners();
    } catch (e) {
      error = e.toString();
      notifyListeners();
    }
  }
}
