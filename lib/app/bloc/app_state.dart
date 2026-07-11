part of 'app_bloc.dart';

enum AppStatus {
  locked,
  unlocked,
}

class AppState extends Equatable {
  const AppState._({
    required this.status,
  });
  final AppStatus status;

  const AppState.locked() : this._(status: AppStatus.locked);
  const AppState.unlocked() : this._(status: AppStatus.unlocked);

  @override
  List<Object?> get props => [status];
}