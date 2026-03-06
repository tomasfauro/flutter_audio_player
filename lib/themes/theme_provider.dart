import 'package:flutter/material.dart';
import 'dark_mode.dart';
import 'light_mode.dart';

class ThemeProvider extends ChangeNotifier {
  // Inicialmente, el tema es claro [cite: 899]
  ThemeData _themeData = lightMode;

  // Método getter para obtener el tema actual [cite: 900]
  ThemeData get themeData => _themeData;

  // Getter para saber si estamos en modo oscuro [cite: 902]
  bool get isDarkMode => _themeData == darkMode;

  // Setter para actualizar el tema [cite: 904]
  set themeData(ThemeData themeData) {
    _themeData = themeData;
    // Actualiza la interfaz de usuario [cite: 907, 908]
    notifyListeners();
  }

  // Método para alternar entre los dos temas [cite: 909, 910]
  void toggleTheme() {
    if (_themeData == lightMode) {
      _themeData = darkMode;
    } else {
      _themeData = lightMode;
    }
    // Notifica a los widgets para que se reconstruyan con los nuevos colores [cite: 917, 918]
    notifyListeners();
  }
}