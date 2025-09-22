import 'package:flutter/material.dart';
import 'package:watch_it/watch_it.dart';
import 'package:watch_it_app/models/counter_model.dart';

class CounterTextFieldWidget extends WatchingWidget {
  const CounterTextFieldWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = di<CounterModel>().controller;
    registerHandler(
      select: ((CounterModel x) => x.counter),
      handler: (context, value, cancel) {
        di<CounterModel>().controller.text = di<CounterModel>().counter.value
            .toString();
      },
    );
    return TextField(
      controller: controller,
      onChanged: (value) =>
          di<CounterModel>().counter.value = int.tryParse(value) ?? 0,
    );
  }
}
