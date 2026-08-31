import '../../../data/model/sources_response/Source.dart';

sealed class SourcesStates {}
class LoadingState extends SourcesStates{

}
class ErrorState extends SourcesStates{
  String message;
  ErrorState(this.message);
}
class SuccessState extends SourcesStates{
  List<Source>source;
  SuccessState(this.source);
}
class EmptyListState extends SourcesStates{}
