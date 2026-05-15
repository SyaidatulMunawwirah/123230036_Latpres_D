import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'screens/login_screen.dart';
import 'screens/main_shell.dart';
import 'services/auth_service.dart';
import 'services/cart_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox(CartService.boxName);
  runApp(const LatresShopApp());
}

class LatresShopApp extends StatefulWidget {
  const LatresShopApp({super.key});

  @override
  State<LatresShopApp> createState() => _LatresShopAppState();
}

class _LatresShopAppState extends State<LatresShopApp> {
  final AuthService _authService = AuthService();
  bool _isLoading = true;
  String? _username;

  @override
  void initState() {
    super.initState();
    _loadSession();
  }

  Future<void> _loadSession() async {
    final savedUsername = await _authService.getSavedUsername();
    if (!mounted) return;

    setState(() {
      _username = savedUsername;
      _isLoading = false;
    });
  }

  Future<void> _login(String username) async {
    await _authService.saveUsername(username);
    if (!mounted) return;

    setState(() {
      _username = username;
    });
  }

  Future<void> _logout() async {
    await _authService.logout();
    if (!mounted) return;

    setState(() {
      _username = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Latres Shop',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0F766E),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF7FAF9),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
            side: BorderSide(color: Colors.black.withValues(alpha: 0.06)),
          ),
        ),
      ),
      home: _isLoading
          ? const _SplashScreen()
          : _username == null
          ? LoginScreen(onLogin: _login)
          : MainShell(username: _username!, onLogout: _logout),
    );
  }
}

class _SplashScreen extends StatelessWidget {
  const _SplashScreen();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}
