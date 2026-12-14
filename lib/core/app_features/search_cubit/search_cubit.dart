import 'package:flutter_bloc/flutter_bloc.dart';

/// The text in a screen's search box (lower-cased); [hit] filters a list.
class SearchCubit extends Cubit<String> {
  SearchCubit() : super('');

  void set(String q) => emit(q.trim().toLowerCase());

  /// True when any of [fields] contains the query (or the query is empty).
  bool hit(Iterable<String?> fields) => state.isEmpty || fields.any((f) => (f ?? '').toLowerCase().contains(state));
}
