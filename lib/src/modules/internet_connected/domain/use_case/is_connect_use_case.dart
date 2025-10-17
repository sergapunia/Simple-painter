import 'package:connectivity_plus/connectivity_plus.dart';

class IsConnectUseCase {
  static Future<bool> isConnect()async{
    final results = await Connectivity().checkConnectivity();
    return chekConnectResults(results);
  }
  static bool chekConnectResults(List<ConnectivityResult> results){
    return results.any(
      (result) =>
          result == ConnectivityResult.mobile ||
          result == ConnectivityResult.wifi ||
          result == ConnectivityResult.ethernet ||
          result == ConnectivityResult.other,
    ); 
  }
  static Stream isConnectStream(){
    return  Connectivity().onConnectivityChanged;
  }
}
