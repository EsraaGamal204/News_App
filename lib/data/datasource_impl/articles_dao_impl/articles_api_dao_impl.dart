import 'package:hive_ce/hive.dart';
import 'package:injectable/injectable.dart';
import 'package:news_c17/core/remote/api/api_manager.dart';
import 'package:news_c17/data/datasource/articles_dao.dart';
import 'package:news_c17/data/model/articles_response/Articles_response.dart';
@Named("Api")
@Injectable(as:ArticlesDao)
class ArticlesApiDaoImpl implements ArticlesDao{
  ApiManager apiManager;
  ArticlesApiDaoImpl(this.apiManager);
  @override
  Future<ArticlesResponse> fetchArticles(String sourceId)async {
ArticlesResponse articlesResponse=await apiManager.getArticles(sourceId);
if(articlesResponse.status!="error"){
  var articleBox =await Hive.openBox<ArticlesResponse>("article");
await  articleBox.put(sourceId, articlesResponse);
await articleBox.close();
}
return articlesResponse;
  }

}