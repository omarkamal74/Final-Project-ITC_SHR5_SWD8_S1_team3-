import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';

class StreamListState<T> {
  final bool loading;
  final List<T> items;
  final String? error;

  StreamListState({this.loading = true, List<T>? items, this.error})
      : items = items ?? <T>[];
}

class StreamListCubit<T> extends Cubit<StreamListState<T>> {
  StreamSubscription<List<T>>? _sub;

  StreamListCubit(Stream<List<T>> stream) : super(StreamListState<T>()) {
    _sub = stream.listen(
      (items) => emit(StreamListState<T>(loading: false, items: items)),
      onError: (e) =>
          emit(StreamListState<T>(loading: false, error: e.toString())),
    );
  }

  @override
  Future<void> close() {
    _sub?.cancel();
    return super.close();
  }
}
