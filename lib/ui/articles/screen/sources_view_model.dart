import 'package:flutter/material.dart';
import 'package:news_c17/model/sources_response/Source.dart';

import '../../../core/remote/api/api_manager.dart';

class SourcesViewModel extends ChangeNotifier{
bool isLoading=false;
String? errorMessage;
List<Source>? sourcesList;
  getSources(String categoryId)async{
    errorMessage=null;
    sourcesList=null;
    //loading state
    isLoading = true;
    notifyListeners();
 try{
   var response = await ApiManager.getSources(categoryId);
   isLoading=false;
   // status code 200:success state
   if(response.status!="error"){
sourcesList= response.sources;
   }
// status code 404:error state
   else{
errorMessage =response.message;
   }
   notifyListeners();
 }catch(e){
//exception error
 isLoading=false;
 errorMessage ="No Internet Connection";
 notifyListeners();
 }

  }
}