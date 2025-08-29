import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';

part 'my_custom_nav_bar_states.dart';

class MyCustomNavBarCubit extends Cubit<MyCustomNavBarStates> {
  MyCustomNavBarCubit() : super(MyCustomNavBarInitiaLState());
  int currentIndex = 0;
  void myCustomChangeIndexMethod(int index) {
    currentIndex = index;
    emit(MyCustomNavBarIndexChangedState());
  }
}
