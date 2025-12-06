import 'dart:convert';
import 'data_model.dart';


Future<List<Recipe>> loadRecipesFromJson(String jsonString) async {
  await Future.delayed(const Duration(milliseconds: 200));
  final data = jsonDecode(jsonString);
  if (data is Map && data['recipes'] is List) {
    final list = data['recipes'] as List;
    return list.map((e) => Recipe.fromJson(e as Map<String, dynamic>)).toList();
  } else {
    return [];
  }
}
