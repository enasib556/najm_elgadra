import 'package:flutter_bloc/flutter_bloc.dart';

/// Holds one selected index (filter chip, segment, tab). Screen-scoped.
class SelectionCubit extends Cubit<int> {
  SelectionCubit([super.initial = 0]);

  void select(int index) => emit(index);
}
