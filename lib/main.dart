import 'package:flutter/material.dart';
import 'package:gaming/HomePage.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Import your pages
import 'CreateProfilePage.dart';
import 'DiaryPage.dart'; // 👈 Added DiaryPage import
import 'Weather.dart';
import 'forgotpasswordpage.dart';
import 'signuppage.dart';
// Import common widgets
import 'widgets.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Login UI',
      theme: ThemeData(useMaterial3: true),
      home: const LoginScreen(),
      routes: {
        '/diary': (context) => const DiaryPage(),
        '/home': (context) => const HomePage(),
        '/weather': (context) => const WeatherPage(),
      },
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  String? registeredEmail;
  String? registeredPassword;
  bool _isLoading = true;

  final RegExp emailRegExp = RegExp(
    r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$",
  );

  @override
  void initState() {
    super.initState();
    _loadSavedCredentials();
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _loadSavedCredentials() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      registeredEmail = prefs.getString('email');
      registeredPassword = prefs.getString('password');
      _isLoading = false;
    });
  }

  void _login() {
    if (_formKey.currentState!.validate()) {
      if (registeredEmail == null || registeredPassword == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('No user registered. Please sign up first.'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }
      if (_usernameController.text.trim() == registeredEmail &&
          _passwordController.text == registeredPassword) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const CreateProfilePage()),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Invalid email or password'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    if (_isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF0F0F0),
      body: SafeArea(
        child: Stack(
          children: [
            Container(
              height: 120,
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Color(0xFF4CAF82),
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(80),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    offset: Offset(0, 4),
                    blurRadius: 6,
                  ),
                ],
              ),
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.only(top: 30),
                  child: Text(
                    "Login",
                    style: const TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
            SingleChildScrollView(
              child: SizedBox(
                height: size.height,
                width: size.width,
                child: Column(
                  children: [
                    SizedBox(height: size.height * 0.22),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 36.0),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            RoundedField(
                              controller: _usernameController,
                              hint: 'Email',
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return 'Email is required';
                                } else if (!emailRegExp.hasMatch(
                                  value.trim(),
                                )) {
                                  return 'Enter a valid email';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 18),
                            RoundedField(
                              controller: _passwordController,
                              hint: 'Password',
                              obscure: true,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Password is required';
                                } else if (value.length < 6) {
                                  return 'Password must be at least 6 characters';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 28),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: GreenButton(
                                    text: 'Login',
                                    onPressed: _login,
                                  ),
                                ),
                                const SizedBox(width: 20),
                                Expanded(
                                  child: GreenButton(
                                    text: 'Sign Up',
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              const SignUpPage(),
                                        ),
                                      ).then((_) {
                                        // Reload credentials after signup
                                        _loadSavedCredentials();
                                      });
                                    },
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 28),
                            RedPillButton(
                              text: 'Forgot Password?',
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const ForgotPasswordPage(),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
