import 'package:material_ui/material_ui.dart';

import '../data/navbar_buttons.dart';
import '../widgets/bottom_navbar.dart';

import 'body_screen.dart';
import 'contacts_screen.dart';
import 'history_screen.dart';
import 'about_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIdx = 0;

  final List<Widget> _screens = const [
    BodyScreen(),
    ContactsScreen(),
    HistoryScreen(),
    AboutScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIdx],
      bottomNavigationBar: BottomNavbar(
        currIdx: _selectedIdx,
        onTap: (idx) {
          setState(() {
            _selectedIdx = idx;
          });
        },
        btns: navbarButtons,
      ),
    );
  }
}
