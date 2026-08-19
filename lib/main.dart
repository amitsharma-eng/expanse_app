import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'data/repositories/database_helper.dart';
import 'logic/blocs/expense_bloc.dart';
import 'logic/blocs/expense_event.dart';
import 'presentation/screens/onboarding_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ExpenseBloc(dbHelper: DatabaseHelper.instance)..add(LoadExpenses()),
      child: MaterialApp(
        title: 'Monety Expense Tracker',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF6366F1),
            primary: const Color(0xFF6366F1),
          ),
          useMaterial3: true,
          fontFamily: 'Inter',
        ),
        home: const OnboardingScreen(),
      ),
    );
  }
}
