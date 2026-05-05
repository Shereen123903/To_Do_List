import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';


part 'dark_mode_state.dart';

class DarkModeCubit extends Cubit<DarkModeState> {
  DarkModeCubit() : super(ChangeMode(themeMode: ThemeMode.light));

  void changeAppMode(bool isDark){
    if(isDark){
      emit(ChangeMode(themeMode: ThemeMode.dark));

    }else{
      emit(ChangeMode(themeMode: ThemeMode.light));
    }
    
  }
}
