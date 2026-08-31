import 'package:hive_ce/hive.dart';

import 'Article.dart';
part 'Articles_response.g.dart';
@HiveType(typeId: 2,adapterName:"ArticlesResponseAdapter" )
class ArticlesResponse {
  ArticlesResponse({
      this.status, 
      this.totalResults, 
      this.code, 
      this.message, 
      this.articles,});

  ArticlesResponse.fromJson(dynamic json) {
    status = json['status'];
    totalResults = json['totalResults'];
    code = json['code'];
    message = json['message'];
    if (json['articles'] != null) {
      articles = [];
      json['articles'].forEach((v) {
        articles?.add(Article.fromJson(v));
      });
    }
  }
  @HiveField(0)
  String? status;
  @HiveField(1)
  num? totalResults;
  @HiveField(2)
  String? code;
  @HiveField(3)
  String? message;
  @HiveField(4)
  List<Article>? articles;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['totalResults'] = totalResults;
    map['code'] = code;
    map['message'] = message;
    if (articles != null) {
      map['articles'] = articles?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}