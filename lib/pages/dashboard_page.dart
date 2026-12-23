
import 'package:material_ui/material_ui.dart';
import 'package:classwork_3/pages/aoc_page.dart';
import 'package:classwork_3/pages/arithmatic_page.dart';
import 'package:classwork_3/pages/si_page.dart';
import 'package:classwork_3/pages/studentdetail_page.dart';


class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;

  final List<Widget> lstBottomScreen = [
    AreaOfCirclePage(),
    ArithmaticPage(),
    SiPage(),
    StudentDetailPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        centerTitle: true,
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.circle_outlined),
            label: "AOC",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate),
            label: "Arithmetic",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.percent),
            label: "SI",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Student",
          ),
        ],
        backgroundColor: Colors.amber,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.black,
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
      body: lstBottomScreen[_selectedIndex],
    );
  }
}