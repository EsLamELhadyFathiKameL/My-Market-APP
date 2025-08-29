import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';

class MyCustomSimpLeBLocObserver implements BlocObserver {
  @override
  void onChange(BlocBase bloc, Change change) {
    log("Change In BLoc: $bloc,Change: $change");
  }

  @override
  void onClose(BlocBase bloc) {
    log("CLose BLoc: $bloc");
  }

  @override
  void onCreate(BlocBase bloc) {
    log("Create BLoc: $bloc");
  }

  @override
  void onError(BlocBase bloc, Object error, StackTrace stackTrace) {
    log("Error In BLoc: $bloc,Error: $bloc");
  }

  @override
  void onEvent(Bloc bloc, Object? event) {
    log("Event In BLoc: $bloc,Event: $event");
  }

  @override
  void onTransition(Bloc bloc, Transition transition) {
    log("Transition In BLoc: $bloc,Transition: $transition");
  }
}
