import 'package:http/http.dart' as http;
import 'dart:convert';

class ApiService {
    
  Future<void> sendPush(String token) async {
    
    await http.post(
      Uri.parse("http://localhost:3000/send"),
      headers: {"ContentType": "application/json"},
      body: jsonEncode({
        "token": token,
        "message": "Ring!"
      }),
    );
  }
}