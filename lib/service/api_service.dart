import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/model_home.dart';

class VideoService {
  static const String baseUrl = "https://picsum.photos/v2/list";

  Future<List<ModelHome>> fetchVideos() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);

      final items = data.map((e) => ModelHome.fromJson(e)).toList();

      items.sort((a, b) => b.title.compareTo(a.title));

      return items;
    } else {
      throw Exception("Failed to load data");
    }
  }
}