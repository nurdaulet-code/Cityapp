import 'package:bloc/bloc.dart';
import 'package:cityapp/src/core/service/api_service.dart';
import 'package:cityapp/src/features/home/cubit/home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitialState());

  Future<void> searchCity({required String input}) async {
    emit(HomeLoadingState());
    try {
      final city = await ApiService.searchCity(cityName: input);
      if (city.data.isEmpty) {
        emit(HomeErrorState('Bunday shahay yoq'));
      } else {
        emit(HomeLoadedState(city: city));
      }
    } catch (e) {
      emit(HomeErrorState(e.toString()));
    }
  }
}