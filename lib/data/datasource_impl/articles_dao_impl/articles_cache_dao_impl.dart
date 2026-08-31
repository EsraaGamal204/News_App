import 'package:hive_ce/hive.dart';
import 'package:injectable/injectable.dart';
import 'package:news_c17/data/datasource/articles_dao.dart';
import 'package:news_c17/data/model/articles_response/Articles_response.dart';
@Named("Cache")
@Injectable(as:ArticlesDao )
class ArticlesCacheDaoImpl implements ArticlesDao{
  @override
  Future<ArticlesResponse> fetchArticles(String sourceId)async {
  var articlesBox= await Hive.openBox<ArticlesResponse>("articles");
  ArticlesResponse response = articlesBox.get(sourceId)??ArticlesResponse(articles:[] );
  await articlesBox.close();
  return response;
  }

}