
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:news_c17/repository/articles_repo.dart';
import 'package:news_c17/ui/articles/widget/articles_states.dart';
@injectable

class ArticleViewModel extends Cubit<ArticlesStates>{
  ArticleViewModel(this.articlesRepo):super(LoadingState());
 ArticlesRepo articlesRepo;

  getArticles(String sourceId)async{
    try{
      //loading logic
      emit(LoadingState());
      var response =await articlesRepo.fetchArticles(sourceId);
      if(response.status!="error"){
        //success logic
        emit(SuccessState(response.articles??[]));
      }else{
        //server error logic
        emit(ErrorState(response.message??""));
    }}catch(e){
      //runtime error logic
      emit(ErrorState("No Internet Connection"));
    }
  }
}