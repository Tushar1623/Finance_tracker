import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:ui';
import 'screens/home_screen.dart';
import 'screens/cards_screen.dart';
import 'screens/expenses_screen.dart';
import 'screens/loans_screen.dart';
import 'screens/reports_screen.dart';
import 'screens/tools_screen.dart';
import 'services/card_service.dart';
import 'services/expense_service.dart';
import 'services/loan_service.dart';

void main() {
  runApp(const FinanceTrackerApp());
}

class FinanceTrackerApp extends StatelessWidget {
  const FinanceTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CardService()),
        ChangeNotifierProvider(create: (_) => ExpenseService()),
        ChangeNotifierProvider(create: (_) => LoanService()),
      ],
      child: MaterialApp(
        title: 'Finance Tracker',
        theme: ThemeData(
          brightness: Brightness.dark,
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF7C3AED), // Vibrant purple
            brightness: Brightness.dark,
            primary: const Color(0xFF7C3AED), // Purple
            secondary: const Color(0xFF0FF0FC), // Neon cyan
            background: const Color(0xFF101014),
            surface: const Color(0xFF101014),
            onPrimary: Colors.white,
            onSecondary: Colors.black,
            onBackground: Colors.white,
            onSurface: Colors.white,
            error: Colors.redAccent,
            onError: Colors.white,
          ),
          useMaterial3: true,
          fontFamily: 'Roboto',
          scaffoldBackgroundColor: const Color(0xFF101014),
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.transparent,
            elevation: 0,
            centerTitle: true,
            titleTextStyle: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 24,
              color: Colors.white,
              letterSpacing: 1.2,
            ),
          ),
          cardTheme: CardThemeData(
            elevation: 12,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
            color: Color(0x14FFFFFF),
            shadowColor: Colors.black54,
            margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 0),
          ),
          bottomNavigationBarTheme: const BottomNavigationBarThemeData(
            backgroundColor: Color(0xFF101014),
            selectedItemColor: Color(0xFF16FF00),
            unselectedItemColor: Colors.white,
            elevation: 0,
            showUnselectedLabels: true,
            type: BottomNavigationBarType.fixed,
          ),
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          pageTransitionsTheme: const PageTransitionsTheme(
            builders: {
              TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
              TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
            },
          ),
          textTheme: const TextTheme(
            headlineLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
            headlineMedium: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
            titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: Colors.white),
            bodyLarge: TextStyle(fontSize: 18, color: Colors.white70),
            bodyMedium: TextStyle(fontSize: 16, color: Colors.white60),
            labelLarge: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Color(0xFF0FF0FC)),
          ),
          extensions: <ThemeExtension<dynamic>>[
            PremiumTheme(
              mainGradient: const LinearGradient(
                colors: [
                  Color(0xFF181A20), // Deep dark
                  Color(0xFF7C3AED), // Vibrant purple
                  Color(0xFF0FF0FC), // Neon cyan
                  Color(0xFF23263A), // Soft blue-black
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                stops: [0.0, 0.4, 0.7, 1.0],
              ),
              glassColor: Colors.white.withOpacity(0.08),
              borderRadius: 32.0,
            ),
          ],
        ),
        home: const MainScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}

class PremiumTheme extends ThemeExtension<PremiumTheme> {
  final LinearGradient mainGradient;
  final Color glassColor;
  final double borderRadius;
  const PremiumTheme({required this.mainGradient, required this.glassColor, required this.borderRadius});
  @override
  PremiumTheme copyWith({LinearGradient? mainGradient, Color? glassColor, double? borderRadius}) => PremiumTheme(
    mainGradient: mainGradient ?? this.mainGradient,
    glassColor: glassColor ?? this.glassColor,
    borderRadius: borderRadius ?? this.borderRadius,
  );
  @override
  PremiumTheme lerp(ThemeExtension<PremiumTheme>? other, double t) {
    if (other is! PremiumTheme) return this;
    return PremiumTheme(
      mainGradient: LinearGradient(
        colors: List.generate(mainGradient.colors.length, (i) => Color.lerp(mainGradient.colors[i], other.mainGradient.colors[i], t)!),
        begin: mainGradient.begin,
        end: mainGradient.end,
      ),
      glassColor: Color.lerp(glassColor, other.glassColor, t)!,
      borderRadius: lerpDouble(borderRadius, other.borderRadius, t)!,
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const CardsScreen(),
    const LoansScreen(),
    const ExpensesScreen(),
    const ReportsScreen(),
    const ToolsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final premiumTheme = Theme.of(context).extension<PremiumTheme>() ?? const PremiumTheme(
      mainGradient: LinearGradient(
        colors: [
          Color(0xFF181A20),
          Color(0xFF7C3AED),
          Color(0xFF0FF0FC),
          Color(0xFF23263A),
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      glassColor: Color(0xB31A1A2A),
      borderRadius: 24.0,
    );
    return Stack(
      children: [
        // Premium animated gradient background
        AnimatedContainer(
          duration: const Duration(seconds: 1),
          decoration: BoxDecoration(
            gradient: premiumTheme.mainGradient,
          ),
        ),
        // Glassmorphism overlay
        BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
          child: Container(
            color: premiumTheme.glassColor,
          ),
        ),
        // Main content
        Scaffold(
          backgroundColor: Colors.transparent,
          body: AnimatedSwitcher(
            duration: const Duration(milliseconds: 400),
            child: IndexedStack(
              key: ValueKey(_selectedIndex),
              index: _selectedIndex,
              children: _screens,
            ),
          ),
          bottomNavigationBar: NavigationBar(
            selectedIndex: _selectedIndex,
            onDestinationSelected: (int index) {
              setState(() {
                _selectedIndex = index;
              });
            },
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home),
                label: 'Home',
              ),
              NavigationDestination(
                icon: Icon(Icons.credit_card_outlined),
                selectedIcon: Icon(Icons.credit_card),
                label: 'Cards',
              ),
              NavigationDestination(
                icon: Icon(Icons.account_balance_outlined),
                selectedIcon: Icon(Icons.account_balance),
                label: 'Loans',
              ),
              NavigationDestination(
                icon: Icon(Icons.receipt_outlined),
                selectedIcon: Icon(Icons.receipt),
                label: 'Expenses',
              ),
              NavigationDestination(
                icon: Icon(Icons.analytics_outlined),
                selectedIcon: Icon(Icons.analytics),
                label: 'Reports',
              ),
              NavigationDestination(
                icon: Icon(Icons.calculate_outlined),
                selectedIcon: Icon(Icons.calculate),
                label: 'Tools',
              ),
            ],
          ),
        ),
      ],
    );
  }
}
