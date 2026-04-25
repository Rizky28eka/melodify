import 'package:flutter/material.dart';
import '../../AppStyle.dart';

class ThemeStorePage extends StatefulWidget {
  const ThemeStorePage({super.key});

  @override
  State<ThemeStorePage> createState() => _ThemeStorePageState();
}

class _ThemeStorePageState extends State<ThemeStorePage> {
  final List<Map<String, dynamic>> themes = [
    {"name": "Midnight Dark", "colors": [Color(0xff10121D), Color(0xff1A212E)], "active": true},
    {"name": "Glassmorphism", "colors": [Color(0xff2A2D3E), Color(0xff3B3E51)], "active": false},
    {"name": "Ocean Blue", "colors": [Color(0xff0F2027), Color(0xff203A43)], "active": false},
    {"name": "Forest Green", "colors": [Color(0xff134E5E), Color(0xff71B280)], "active": false},
    {"name": "Sunset Red", "colors": [Color(0xff870000), Color(0xff190A05)], "active": false},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: TColor.bg,
        elevation: 0,
        title: const Text("Theme Customizer"),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(20),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 20,
          mainAxisSpacing: 20,
          childAspectRatio: 0.9,
        ),
        itemCount: themes.length,
        itemBuilder: (context, index) {
          var theme = themes[index];
          return GestureDetector(
            onTap: () {
              setState(() {
                for (var t in themes) {
                  t["active"] = false;
                }
                theme["active"] = true;
              });
            },
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: theme["active"] ? TColor.primary : Colors.white12,
                  width: theme["active"] ? 2 : 1,
                ),
              ),
              child: Column(
                children: [
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: theme["colors"] as List<Color>,
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: theme["active"]
                          ? const Center(child: Icon(Icons.check_circle, color: Colors.white, size: 40))
                          : null,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Text(
                      theme["name"].toString(),
                      style: TextStyle(
                        color: theme["active"] ? TColor.primary : TColor.primaryText,
                        fontWeight: theme["active"] ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
