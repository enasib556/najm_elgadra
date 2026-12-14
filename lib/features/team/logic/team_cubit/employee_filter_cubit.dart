import 'package:flutter_bloc/flutter_bloc.dart';

/// Search query + "team / all employees" segment for employee pickers.
class EmployeeFilter {
  final String query;
  final bool all;

  const EmployeeFilter({this.query = '', this.all = false});
}

class EmployeeFilterCubit extends Cubit<EmployeeFilter> {
  EmployeeFilterCubit() : super(const EmployeeFilter());

  void search(String q) => emit(EmployeeFilter(query: q, all: state.all));

  void showAll(bool all) => emit(EmployeeFilter(query: state.query, all: all));
}
