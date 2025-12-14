import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:project_silvia/models/space.dart';

class SpaceProvider extends ChangeNotifier {
  Future<List<Space>> getRecomendedSpaces() async {
    try {
      final url = Uri.parse(
        'http://192.168.1.25:8000/spaces', // 🔥 Api nya IP nya pakek ip laptop ko
      );

      final response = await http.get(url);

      debugPrint('STATUS: ${response.statusCode}');
      debugPrint('BODY: ${response.body}');

      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        return data.map((e) => Space.fromJson(e)).toList();
      } else {
        return [];
      }
    } catch (e) {
      debugPrint('ERROR: $e');
      return [];
    }
  }
}
