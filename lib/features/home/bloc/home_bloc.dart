import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../repositories/home_repository.dart';
import '../models/home_item_model.dart';

part 'home_event.dart';

part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final HomeRepository _homeRepository;

  HomeBloc({required HomeRepository homeRepository}) : _homeRepository=homeRepository, super(HomeInitial()) {
    on<HomeEvent>((event, emit) {
      // TODO: implement event handler
    });
    // Event handlers register
    on<LoadHomeItemsEvent>(_onLoadHomeItems);
    on<RefreshHomeItemsEvent>(_onRefreshHomeItems);
  }

  Future<void> _onLoadHomeItems(LoadHomeItemsEvent event, Emitter<HomeState> emit) async {
    emit(HomeLoading());

    try {
      final items = await _homeRepository.getHomeItems();
      emit(HomeSuccess(items));
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }

  Future<void> _onRefreshHomeItems(RefreshHomeItemsEvent event, Emitter<HomeState> emit) async {
    try {
      final items = await _homeRepository.getHomeItems();
      emit(HomeSuccess(items));
    } catch (e) {
      // Keep showing previous data on refresh failure
    }
  }
}
