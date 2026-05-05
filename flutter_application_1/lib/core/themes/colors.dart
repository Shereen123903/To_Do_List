import 'package:flutter/material.dart';

class AppTheme {
  // 🌞 LIGHT
  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,

    colorScheme: ColorScheme.light(
      // 🎯 Primary
      primary: Color(0xff4338CA),  
      // pLinearColor
      secondary: Color(0xff4D41DF),
      // sLinearColor
      tertiary: Color(0xff675DF9),

      // bgColor
      surface: Color(0xffF8F9FD),
      background: Color(0xffF8F9FD),
      // selectedCountainrtColor
      surfaceContainerHighest: Color(0xffEEF2FF),
      // unSelectedColor
      surfaceContainerLow:  Color(0xff94A3B8),
      // unSelectedButtonColor
      surfaceContainer: Color(0xffF2F3F7),
      // containerIconColor2
      surfaceTint: Color(0xffF1F5F9),

      // whiteColor
      onPrimary: Colors.white,
      // titleTextColor
      onSurface: Color(0xff191C1F),
      // hintTextColor
      outline: Color(0xff464555),

      // iconColor
      onSurfaceVariant: Color(0xffC7C4D8),

      // 🔴 pending
      error: Color(0xffAC2649),
      onErrorContainer:Color(0xffFFF1F2) ,
      onError:  Color(0xff006B5C),
    ),

    scaffoldBackgroundColor: Color(0xffF8F9FD),

    appBarTheme: AppBarTheme(
      backgroundColor: Color(0xffF8F9FD),
      foregroundColor: Color(0xff191C1F),
      elevation: 0,
    ),

    textTheme: TextTheme(
      titleLarge: TextStyle(color: Color(0xff191C1F)),
      bodyMedium: TextStyle(color: Color(0xff464555)),
    ),

    iconTheme: IconThemeData(
      color: Color(0xffC7C4D8),
    ),
  );


//   // 🌙 DARK THEME (NEW)
//   static final ThemeData darkTheme = ThemeData(
//   useMaterial3: true,

//   colorScheme: ColorScheme.dark(
//     // 🎯 Primary (lighter for dark mode)
//     primary: Color(0xff6C63FF),
//     secondary: Color(0xff4D41DF),
//     tertiary: Color(0xff8B85FF),

//     // 🌫 Background / Surfaces
//     surface: Color(0xff1E1E2E),
//     background: Color(0xff121212),
//     surfaceContainerHighest: Color(0xff2A2A3D),
//     surfaceContainer: Color(0xff1F1F2C),
//     // unSelectedColor
//       surfaceContainerLow:  Color(0xff94A3B8),
//     surfaceTint: Color(0xff2C2C3A),

//     // ✍️ Text
//     onPrimary: Colors.white,
//     onSurface: Color(0xffE6E6E6),
//     outline: Color(0xffB3B3B3),

//     // 🔘 Icons / inactive
//     onSurfaceVariant: Color(0xffC7C4D8),

//     // 🔴 States
//     error: Color(0xffFF4D6D),
//     onError:  Color(0xff006B5C),
//   ),

//   scaffoldBackgroundColor: Color(0xff121212),

//   appBarTheme: AppBarTheme(
//     backgroundColor: Color(0xff121212),
//     foregroundColor: Color(0xffE6E6E6),
//     elevation: 0,
//   ),

//   textTheme: TextTheme(
//     titleLarge: TextStyle(color: Colors.white),
//     bodyMedium: TextStyle(color: Color(0xffB3B3B3)),
//   ),

//   iconTheme: IconThemeData(
//     color: Color(0xffC7C4D8),
//   ),
// );

static final ThemeData darkTheme = ThemeData(
  useMaterial3: true,

  colorScheme: const ColorScheme.dark(
    // 🎯 Primary (هادئ ومش مزعج)
    primary: Color(0xff7C7CFF),
    secondary: Color(0xff5B52E8),
    tertiary: Color(0xff9A94FF),

    // 🌑 Background (Dark حقيقي مش رمادي فاتح)
    background: Color(0xff0F0F1A),
    surface: Color(0xff1A1A2B),

    // Containers (طبقات UI)
    surfaceContainerHighest: Color(0xff2A2A40),
    surfaceContainer: Color(0xff1F1F33),
    surfaceContainerLow: Color.fromARGB(255, 171, 188, 211),
    surfaceTint: Color(0xff2A2A40),

    // ✍️ Text (مريح للعين مش أبيض صريح)
    onPrimary: Colors.white,
    onSurface: Color(0xffE4E4E7),   // softer white
    outline: Color(0xffA1A1AA),

    // 🔘 Icons / inactive
    onSurfaceVariant: Color(0xff8F8FA3),

    // 🔴 Error
    error: Color(0xffFF5C7A),
    onError: Color.fromARGB(255, 107, 214, 161),
  ),

  scaffoldBackgroundColor: Color(0xff0F0F1A),

  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xff0F0F1A),
    foregroundColor: Color(0xffE4E4E7),
    elevation: 0,
  ),

  textTheme: const TextTheme(
    titleLarge: TextStyle(color: Color(0xffE4E4E7)),
    bodyMedium: TextStyle(color: Color(0xffA1A1AA)),
  ),

  iconTheme: const IconThemeData(
    color: Color(0xff8F8FA3),
  ),
);
}


