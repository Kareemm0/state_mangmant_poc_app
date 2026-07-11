import 'package:change_app_theme_application/counter_cubit.dart';
import 'package:change_app_theme_application/counter_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CounterCubit(),
      child: Scaffold(
        appBar: AppBar(title: const Text("Counter App")),
        body: Center(
          child: BlocBuilder<CounterCubit, CounterState>(
            builder: (context, state) {
              final cubit = context.read<CounterCubit>();
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Counter Value", style: TextStyle(fontSize: 22)),

                  const SizedBox(height: 20),

                  Text(
                    "${state.counter}",
                    style: const TextStyle(
                      fontSize: 60,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 40),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: cubit.decreament,
                        child: const Icon(Icons.remove),
                      ),

                      const SizedBox(width: 20),

                      ElevatedButton(
                        onPressed: cubit.increament,
                        child: const Icon(Icons.add),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  FilledButton(
                    onPressed: cubit.reset,
                    child: const Text("Reset"),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
