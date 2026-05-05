part of 'dark_mode_cubit.dart';

abstract class DarkModeState {
  ThemeMode themeMode;
  DarkModeState({required this.themeMode});

}

final class ChangeMode extends DarkModeState {
  ChangeMode({required super.themeMode}) ;
}
