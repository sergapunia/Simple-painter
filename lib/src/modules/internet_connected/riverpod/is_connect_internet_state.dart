import 'package:flutter_riverpod/legacy.dart';
import 'package:painter_test_project/src/modules/internet_connected/domain/use_case/is_connect_use_case.dart';

// Состояние для отслеживания подключения пользователя к сети

final connectivityStateProvider =
    StateNotifierProvider<ConnectivityNotifier, bool>(
      (ref) => ConnectivityNotifier(),
    );

class ConnectivityNotifier extends StateNotifier<bool> {
  ConnectivityNotifier() : super(false) {
    _initializeConnectivity();
  }
  Future<void> _initializeConnectivity() async {
    state = await IsConnectUseCase.isConnect();
    _listenToConnectivity();
  }

  void _listenToConnectivity() {
    IsConnectUseCase.isConnectStream().listen((results) {
      state = IsConnectUseCase.chekConnectResults(results);
    });
  }
}
