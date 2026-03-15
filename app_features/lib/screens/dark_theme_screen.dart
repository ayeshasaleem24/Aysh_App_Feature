import 'package:flutter/material.dart';

class DarkThemeScreen extends StatefulWidget {
  @override
  State<DarkThemeScreen> createState() => _DarkThemeScreenState();
}

class _DarkThemeScreenState extends State<DarkThemeScreen> {
  bool dark = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Debug banner remove
      theme: dark ? ThemeData.dark() : ThemeData.light(),
      home: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.pop(context); // Back arrow ka function
            },
          ),
          title: Text("Dark Theme"),
          centerTitle: true,
          elevation: 4,
          backgroundColor: dark
              ? Colors.grey[900]
              : const Color.fromARGB(255, 211, 234, 252),
        ),
        body: Center(
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            elevation: 6,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    dark ? "Dark Mode" : "Light Mode",
                    style: TextStyle(fontSize: 18),
                  ),
                  SizedBox(width: 20),
                  Switch(
                    value: dark,
                    onChanged: (v) {
                      setState(() {
                        dark = v;
                      });
                    },
                    activeColor: const Color.fromARGB(255, 129, 93, 187),
                    inactiveThumbColor: Colors.grey,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
