import 'package:flutter/material.dart';

void main() {
  runApp(const RunMyApp());
}

class RunMyApp extends StatefulWidget {
  const RunMyApp({super.key});

  @override
  State<RunMyApp> createState() => _RunMyAppState();
}

class _RunMyAppState extends State<RunMyApp> {
  // task 2 - State variable to manage the current theme mode
  ThemeMode _themeMode = ThemeMode.light;

  // method to toggle the theme dynamically and log the change
  void _toggleTheme(bool isDark) {
    setState(() {
      _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    });
    
    // console feedback to confirm state update
    print("Data updated! Current mode is now: $_themeMode");
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Theme Demo',
      
      // step 1 define Light and Dark Themes
      theme: ThemeData(
        brightness: Brightness.light,
        primarySwatch: Colors.blueGrey,
        scaffoldBackgroundColor: Colors.grey[300], // light mode background
      ),
      
      darkTheme: ThemeData.dark(),
      
      themeMode: _themeMode, // Connects the state to the app

      home: Scaffold(
        appBar: AppBar(
          title: const Text('Theme Demo'),
          centerTitle: true, // Centers the title at the top
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // main Content Card
                // task 1 and 3: AnimatedContainer with 500ms duration
                AnimatedContainer(
                  duration: const Duration(milliseconds: 500),
                  padding: const EdgeInsets.all(30),
                  decoration: BoxDecoration(
                    // requirement - grey in light Mode, white in Dark Mode
                    color: _themeMode == ThemeMode.dark ? Colors.white : Colors.grey[400],
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Column(
                    children: [
                      const Icon(Icons.smartphone, size: 50, color: Colors.black54),
                      const SizedBox(height: 10),
                      const Text(
                        'Mobile App Development Testing',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Demonstrating theme switching with smooth animations',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.black87, fontSize: 14),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                // theme Settings Card
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: _themeMode == ThemeMode.dark ? Colors.grey[850] : Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10),
                    ],
                  ),
                  child: Column(
                    children: [
                      const Text(
                        'Theme Settings', 
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)
                      ),
                      const SizedBox(height: 10),
                      // task 2 and 4 - switch with dynamic icons
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.wb_sunny, 
                            color: _themeMode == ThemeMode.light ? Colors.orange : Colors.grey
                          ),
                          const SizedBox(width: 10),
                          Switch(
                            value: _themeMode == ThemeMode.dark,
                            onChanged: _toggleTheme,
                          ),
                          const SizedBox(width: 10),
                          Icon(
                            Icons.nightlight_round, 
                            color: _themeMode == ThemeMode.dark ? Colors.yellow : Colors.grey
                          ),
                        ],
                      ),
                      Text(
                        _themeMode == ThemeMode.dark ? 'Dark Mode' : 'Light Mode',
                        style: const TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 30),

                // secondary controls for manual override
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      onPressed: () => _toggleTheme(false), 
                      child: const Text('Light')
                    ),
                    ElevatedButton(
                      onPressed: () => _toggleTheme(true), 
                      child: const Text('Dark')
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}