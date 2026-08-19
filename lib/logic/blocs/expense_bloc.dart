import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repositories/database_helper.dart';
import 'expense_event.dart';
import 'expense_state.dart';

class ExpenseBloc extends Bloc<ExpenseEvent, ExpenseState> {
  final DatabaseHelper dbHelper;

  ExpenseBloc({required this.dbHelper}) : super(ExpenseInitial()) {
    on<LoadExpenses>((event, emit) async {
      emit(ExpenseLoading());
      try {
        final expenses = await dbHelper.getAllExpenses();
        emit(ExpenseLoaded(expenses));
      } catch (e) {
        emit(ExpenseError(e.toString()));
      }
    });

    on<AddExpense>((event, emit) async {
      try {
        await dbHelper.insert(event.expense);
        add(LoadExpenses());
      } catch (e) {
        emit(ExpenseError(e.toString()));
      }
    });

    on<DeleteExpense>((event, emit) async {
      try {
        await dbHelper.delete(event.id);
        add(LoadExpenses());
      } catch (e) {
        emit(ExpenseError(e.toString()));
      }
    });

    on<UpdateExpense>((event, emit) async {
      try {
        await dbHelper.update(event.expense);
        add(LoadExpenses());
      } catch (e) {
        emit(ExpenseError(e.toString()));
      }
    });
  }
}
