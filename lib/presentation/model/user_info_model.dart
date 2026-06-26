import 'package:ftfl_task_app/presentation/model/dob_model.dart';
import 'package:ftfl_task_app/presentation/model/location_model.dart';
import 'package:ftfl_task_app/presentation/model/name_model.dart';
import 'package:ftfl_task_app/presentation/model/picture_model.dart';

class UserInfoModel {
  final String gender;
  final NameModel name;
  final LocationModel location;
  final String email; 
  final DobModel dob;
  final DobModel registered;
  final String phone;
  final String cell; 
  final PictureModel picture;
  final String nat;

  UserInfoModel({
    required this.gender,
    required this.name,
    required this.location,
    required this.email, 
    required this.dob,
    required this.registered,
    required this.phone,
    required this.cell, 
    required this.picture,
    required this.nat,
  });

  factory UserInfoModel.fromJson(Map<String, dynamic> json) {
    return UserInfoModel(
      gender: json['gender'] ?? '',
      name: NameModel.fromJson(json['name']),
      location: LocationModel.fromJson(json['location']),
      email: json['email'] ?? '', 
      dob: DobModel.fromJson(json['dob']),
      registered: DobModel.fromJson(json['registered']),
      phone: json['phone'] ?? '',
      cell: json['cell'] ?? '', 
      picture: PictureModel.fromJson(json['picture']),
      nat: json['nat'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'gender': gender,
      'name': name.toJson(),
      'location': location.toJson(),
      'email': email, 
      'dob': dob.toJson(),
      'registered': registered.toJson(),
      'phone': phone,
      'cell': cell, 
      'picture': picture.toJson(),
      'nat': nat,
    };
  }
}