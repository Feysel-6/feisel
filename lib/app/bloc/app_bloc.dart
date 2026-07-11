import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'app_event.dart';
part 'app_state.dart';

class AppBloc extends Bloc<AppEvent, AppState> {
  AppBloc() : super(const AppState.locked()){
    on<AppLockRequested>(_onAppLockRequested);
    on<AppUnlockRequested>(_onAppUnlockRequested);
  }

  Timer? _autoLockTimer;

  void _onAppLockRequested(AppLockRequested event, Emitter<AppState> emit) {
    _autoLockTimer?.cancel();
    emit(const AppState.locked());
  }

  void _onAppUnlockRequested(AppUnlockRequested event, Emitter<AppState> emit) {
    emit(const AppState.unlocked());
    _autoLockTimer = Timer(const Duration(minutes: 3), (){
      add(AppLockRequested());
    });
  }

  @override
  Future<void> close() {
    _autoLockTimer?.cancel();
    return super.close();
  }
}

