import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../themes/theme_provider.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // El color de fondo se adapta según el tema secundario definido
        backgroundColor: Theme.of(context).colorScheme.secondary,
        appBar: AppBar(
    title: const Text("SETTINGS"),
    ),
    body: Container(
    decoration: BoxDecoration(
    // Color de fondo del contenedor principal
    color: Theme.of(context).colorScheme.surface,
    borderRadius: BorderRadius.circular(12),
    ),
    padding: const EdgeInsets.all(16),
    margin: const EdgeInsets.all(25),
    child: Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
    // Texto indicativo del modo oscuro
    const Text(
    "Dark Mode",
    style: TextStyle(fontWeight: FontWeight.bold)
    ),

    // Interruptor de estilo iOS para cambiar el tema
    CupertinoSwitch(
    value: Provider.of<ThemeProvider>(context, listen: false).isDarkMode,
    onChanged: (value) =>
    Provider.of<ThemeProvider>(context, listen: false).toggleTheme(),
    ),
    ],
    ),
    ),
    );
  }
}