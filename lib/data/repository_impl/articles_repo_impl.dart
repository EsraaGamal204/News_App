import 'package:injectable/injectable.dart';
import 'package:news_c17/data/datasource/articles_dao.dart';
import 'package:news_c17/data/model/articles_response/Articles_response.dart';
import 'package:news_c17/repository/articles_repo.dart';

import '../../core/remote/api/internet_checker.dart';
@Injectable(as:ArticlesRepo)
class ArticlesRepoImpl implements ArticlesRepo{
  ArticlesDao apiArticlesDao;
  ArticlesDao cacheArticlesDao;
  ArticlesRepoImpl(@Named("Api")this.apiArticlesDao,@Named("Cache")this.cacheArticlesDao);
  @override
  Future<ArticlesResponse> fetchArticles(String sourceId) async{
    bool isConnected= await  InternetChecker.checkConnection();
    if(isConnected){
      return  apiArticlesDao.fetchArticles(sourceId);
    }else{
      return  cacheArticlesDao.fetchArticles(sourceId);
    }

  }

}