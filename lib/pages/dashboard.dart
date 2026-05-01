import 'package:flutter/material.dart';
import 'counter_page.dart';
import 'widget_bertingkat_page.dart';
import 'user_input_page.dart';
import 'navigasi_sederhana_page.dart';
import 'dynamic_list_page.dart';
import 'grid_view_page.dart';
import 'tentang_saya_page.dart';

class DashboardPage extends StatefulWidget {
  @override
  _DashboardPageState createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {

  int selectedIndex = -1;

  Widget buildButton(String title, int index) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedIndex = index;
        });

        if (index == 0) {
          Navigator.push(context,
              MaterialPageRoute(builder: (_) => CounterPage()));
        } else if (index == 1) {
          Navigator.push(context,
              MaterialPageRoute(builder: (_) => WidgetBertingkatPage()));
        } else if (index == 2) {
          Navigator.push(context,
              MaterialPageRoute(builder: (_) => UserInputPage()));
        } else if (index == 3) {
          Navigator.push(context,
              MaterialPageRoute(builder: (_) => DynamicListPage()));
        } else if (index == 4) {
          Navigator.push(context,
              MaterialPageRoute(builder: (_) => FirstPage()));
        } else if (index == 5) {
          Navigator.push(context,
              MaterialPageRoute(builder: (_) => GridViewPage()));
        } else if (index == 6) {
          Navigator.push(context,
              MaterialPageRoute(builder: (_) => TentangSayaPage()));
        }
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        margin: EdgeInsets.symmetric(vertical: 8),
        padding: EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: selectedIndex == index
              ? Colors.white
              : Colors.white.withOpacity(0.25),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              color: selectedIndex == index
                  ? Color(0xFFFF6B9D)
                  : Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFFF6B9D),
              Color(0xFFC471ED),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Text("MyPorto",
                  style: TextStyle(fontSize: 28, color: Colors.white)),

              SizedBox(height: 10),

              Text("Portfolio",
                  style: TextStyle(color: Colors.white70)),

              SizedBox(height: 30),

              buildButton("Counter", 0),
              buildButton("Widget Bertingkat", 1),
              buildButton("User Input Example", 2),
              buildButton("Dynamic List Example", 3),
              buildButton("Navigasi Sederhana", 4),
              buildButton("Grid View", 5),
              buildButton("Tentang Saya", 6),
            ],
          ),
        ),
      ),
    );
  }
}