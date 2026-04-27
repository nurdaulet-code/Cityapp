
import 'package:cityapp/src/features/home/models/city_model.dart';

abstract class HomeState {} 

class HomeInitialState extends HomeState {}

class HomeLoadingState extends HomeState {}

class HomeLoadedState extends HomeState {
  final CityModel? city;
  HomeLoadedState({
    this.city,
  });
}

class HomeErrorState extends HomeState {
  final String errorText;
  HomeErrorState(this.errorText);
}