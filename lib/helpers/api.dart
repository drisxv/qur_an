import 'dart:convert';
import 'package:http/http.dart' as http;

class Api {
  // Method GET
  Future<dynamic> get(String url) async {
    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw 'Error with StatusCode : ${response.statusCode}';
      }
    } catch (e) {
      throw 'Error During Communicate: $e';
    }
  }

  // Method POST
  Future<dynamic> post(String url, {required Map<String, dynamic> body}) async {
    try {
      final response = await http.post(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(body),
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw 'Error with StatusCode : ${response.statusCode}';
      }
    } catch (e) {
      throw 'Error During Communicate: $e';
    }
  }
}
