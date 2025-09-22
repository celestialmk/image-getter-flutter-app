import 'package:watch_it/watch_it.dart';
import 'package:watch_it_app/models/counter_model.dart';

void initializeDependencies() {
  di.registerSingleton<CounterModel>(CounterModel());
}
