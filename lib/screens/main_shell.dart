import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../services/connectivity_service.dart';
import 'eligibility_screen.dart';
import 'helper_screen.dart';
import 'home_screen.dart';
import 'profile_screen.dart';
import 'saved_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int index = 0;
  final pages = const [
    HomeScreen(),
    EligibilityScreen(),
    HelperScreen(),
    SavedScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final kn = Localizations.localeOf(context).languageCode == 'kn';

    return Scaffold(
      body: Column(
        children: [
          ValueListenableBuilder<bool>(
            valueListenable: offline,
            builder: (context, isOffline, _) {
              if (!isOffline) return const SizedBox.shrink();
              return Container(
                width: double.infinity,
                color: Colors.red.shade700,
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: SafeArea(
                  bottom: false,
                  child: Text(
                    context.tr('offline'),
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              );
            },
          ),
          Expanded(
            child: IndexedStack(index: index, children: pages),
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (i) => setState(() => index = i),
        destinations: [
          NavigationDestination(
              icon: const Icon(Icons.home), label: context.tr('home')),
          NavigationDestination(
              icon: const Icon(Icons.fact_check), label: context.tr('check')),
          NavigationDestination(
              icon: const Icon(Icons.support_agent),
              label: kn ? 'ಸಹಾಯಕ' : 'Helper'),
          NavigationDestination(
              icon: const Icon(Icons.favorite), label: context.tr('saved')),
          NavigationDestination(
              icon: const Icon(Icons.person), label: context.tr('profile')),
        ],
      ),
    );
  }
}