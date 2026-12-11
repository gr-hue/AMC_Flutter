import 'package:flutter/material.dart';


void main() {
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});


  static const Color lightPurple = Color(0xFFE6D9FF);
  static const Color mediumPurple = Color(0xFFB38CFF);
  static const Color darkPurple = Color(0xFF5B2EA6);


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: mediumPurple,
          primary: darkPurple,
          surface: lightPurple,
        ),
        scaffoldBackgroundColor: const Color(0xFFF7F3FF),
        appBarTheme: const AppBarTheme(
          backgroundColor: lightPurple,
          foregroundColor: darkPurple,
          elevation: 0,
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: darkPurple,
          foregroundColor: Colors.white,
        ),
        iconTheme: const IconThemeData(color: darkPurple),
      ),
      home: const HomePage(),
    );
  }
}


class HomePage extends StatelessWidget {
  const HomePage({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // 1. Burger menu (top-left)
        leading: IconButton(
          icon: const Icon(Icons.menu),
          tooltip: 'Menu',
          onPressed: () {},
        ),
        actions: [
          // 3. User profile (top-right)
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: IconButton(
              tooltip: 'Profile',
              onPressed: () {},
              icon: const CircleAvatar(
                radius: 16,
                backgroundColor: Color(0xFFB38CFF),
                child: Icon(Icons.person, color: Colors.white, size: 18),
              ),
            ),
          ),
        ],
      ),


      // Middle box (card with rows and a text box at the bottom)
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: Card(
            color: Colors.white,
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Color(0xFFE6D9FF),
                      child: Icon(Icons.circle, color: Color(0xFF5B2EA6), size: 10),
                    ),
                    title: Text('User feedback 1'),
                  ),
                  const ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Color(0xFFE6D9FF),
                      child: Icon(Icons.circle, color: Color(0xFF5B2EA6), size: 10),
                    ),
                    title: Text('Userfeedback 2'),
                  ),
                  const SizedBox(height: 12),
                  // T.B (text box)
                  TextField(
                    decoration: InputDecoration(
                      hintText: 'Text box',
                      filled: true,
                      fillColor: const Color(0xFFF7F3FF),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),


      // 2. Chat icon (bottom-right)
      floatingActionButton: FloatingActionButton(
        tooltip: 'Chat',
        onPressed: () {},
        child: const Icon(Icons.chat_bubble_outline),
      ),
    );
  }
}