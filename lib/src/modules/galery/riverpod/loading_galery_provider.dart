import 'package:flutter_riverpod/legacy.dart';

final loadingItemGalery = StateProvider<LoadingGaleryState>((ref)=> LoadingGaleryState.empty());


class LoadingGaleryState {
  final bool isLoading;
  final String? itemLoading;
  LoadingGaleryState({
    required this.isLoading,
    this.itemLoading,
  });

  factory LoadingGaleryState.loading(){
    return LoadingGaleryState(isLoading: true, itemLoading: null);
  }

  factory LoadingGaleryState.withId(String? id){
    return LoadingGaleryState(isLoading: true, itemLoading: id);
  }

  factory LoadingGaleryState.empty(){
    return LoadingGaleryState(isLoading: false, itemLoading: null);
  }

  LoadingGaleryState copyWith({
    bool? isLoading,
    String? itemLoading,
  }) {
    return LoadingGaleryState(
      isLoading: isLoading ?? this.isLoading,
      itemLoading: itemLoading ?? this.itemLoading,
    );
  }
}

