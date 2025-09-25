import 'package:http/http.dart';
import 'package:sampan/model.dart';
import 'dart:convert';

class Service {

  Future<List<PostModel>> fetchData(String endpoint) async {
    try {
      final response = await get(
        Uri.parse('https://jsonplaceholder.typicode.com/$endpoint'),
      );
      if (response.statusCode != 200) {
        throw Exception('Failed to load data');
      } else {
        print(response.body);
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => PostModel.fromJson(json)).toList();
        // return data;
      }
    } catch (e) {
      rethrow;
    }
  }
}
