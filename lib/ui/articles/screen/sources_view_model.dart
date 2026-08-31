
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:news_c17/repository/sources_repo.dart';
import 'package:news_c17/ui/articles/screen/sources_states.dart';
@injectable
class SourcesViewModel extends Cubit<SourcesStates>{
  SourcesViewModel(this.sourcesRepo):super(LoadingState());
  SourcesRepo sourcesRepo;
  getSources(String categoryId)async{
 try{
   //loading logic
   emit(LoadingState());
   var response= await sourcesRepo.fetchSources(categoryId);
   if(response.status!="error"){
     //success Logic
     emit(SuccessState(response.sources??[]));
   }
   else{
     //server error logic
     emit(ErrorState(response.message??""));
   }
 }catch(e){
//runtime error logic
 emit(ErrorState("No Internet Connection"));
 }
  }


}