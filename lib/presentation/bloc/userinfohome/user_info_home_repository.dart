import 'dart:convert';

import 'package:ftfl_task_app/presentation/model/user_info_model.dart';
import 'package:http/http.dart' as http;

class UserInfoHomeRepository {
  Future<List<UserInfoModel>> getUserInfo() async {
    try {
      String uri = "https://randomuser.me/api/?results=20";
      final response = await http.get(Uri.parse(uri));

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);

        final List usersData = data['results'];

        return usersData.map((e) => UserInfoModel.fromJson(e)).toList();
      }
      throw Exception('Failed to load users');
    } catch (e) {
      throw Exception('Failed to load users');
    }
  }
}
