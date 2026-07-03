import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'theme.dart';
import 'localization/app_localizations.dart';
import 'localization/locale_provider.dart';
import 'screens/home_screen.dart';
import 'screens/scan_result_screen.dart';
import 'screens/diagnosis_history_screen.dart';
import 'screens/profile_screen.dart';

/// Global locale provider instance accessible from anywhere.
final localeProvider = LocaleProvider();

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Lock to portrait mode only
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(const RiceGuardApp());
}

class RiceGuardApp extends StatelessWidget {
  const RiceGuardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: localeProvider,
      builder: (context, _) {
        return AppLocalizations(
          locale: localeProvider.locale,
          child: MaterialApp(
            title: 'RiceGuard AI',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            home: const MainShell(),
          ),
        );
      },
    );
  }
}

/// Root shell widget that manages the BottomNavigationBar and screen switching.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  // Use IndexedStack to preserve state across tab switches
  final List<Widget> _screens = const [
    HomeScreen(),
    ScanResultScreen(),
    DiagnosisHistoryScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.home_outlined),
            activeIcon: const Icon(Icons.home),
            label: context.tr('navHome'),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.document_scanner_outlined),
            activeIcon: const Icon(Icons.document_scanner),
            label: context.tr('navScan'),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.history_outlined),
            activeIcon: const Icon(Icons.history),
            label: context.tr('navHistory'),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.person_outline),
            activeIcon: const Icon(Icons.person),
            label: context.tr('navProfile'),
          ),
        ],
      ),
    );
  }
}
