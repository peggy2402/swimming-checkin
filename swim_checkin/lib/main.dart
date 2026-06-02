import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'logic/blocs/check_in/check_in_bloc.dart';
import 'logic/blocs/check_in/check_in_state.dart';
import 'presentation/screens/home/home_dashboard.dart';
import 'presentation/screens/login/login_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CheckInBloc(),
      child: MaterialApp(
        title: 'Pool Check-in',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.blue,
          primaryColor: Colors.blueAccent,
          scaffoldBackgroundColor: Colors.white,
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        ),
        home: const BlocRouter(),
      ),
    );
  }
}

class BlocRouter extends StatelessWidget {
  const BlocRouter({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CheckInBloc, CheckInState>(
      builder: (context, state) {
        if (state.isAuthenticated) {
          return const HomeDashboard();
        }
        return const LoginScreen();
      },
    );
  }
}
