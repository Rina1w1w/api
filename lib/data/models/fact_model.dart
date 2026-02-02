import '../../domain/entities/fact.dart';

class FactModel extends Fact 
{
  FactModel({required super.text});

  factory FactModel.fromJson(Map<String, dynamic> json) 
  {
    return FactModel(text: json['fact']);
  }
}