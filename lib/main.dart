import 'package:change_app_theme_application/app_theme_cubit.dart';
import 'package:change_app_theme_application/app_theme_state.dart';
import 'package:change_app_theme_application/counter_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(
    BlocProvider(create: (context) => AppThemeCubit(), child: const MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppThemeCubit, AppThemeState>(
      builder: (context, state) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Flutter Demo',
          theme: state.isDark ? ThemeData.dark() : ThemeData.light(),
          home: const CounterScreen(),
        );
      },
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<AppThemeCubit>().state.isDark;

    return Scaffold(
      appBar: AppBar(title: const Text("Theme Example")),
      body: Center(
        child: Switch(
          value: isDark,
          onChanged: (_) {
            context.read<AppThemeCubit>().toggleTheme();
          },
        ),
      ),
    );
  }
}
