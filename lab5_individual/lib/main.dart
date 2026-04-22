import 'package:flutter/material.dart';

bool validateEmail(String email) => RegExp(r'\S+@\S+\.\S+').hasMatch(email);
bool validatePassword(String password) => password.length >= 6;

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key}); // ← додано key

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  String message = '';

  // ✅ Стан Switch (вимкнений за замовчуванням)
  bool isSwitchOn = false;

  void handleLogin() {
    final email = emailController.text;
    final password = passwordController.text;

    if (!validateEmail(email)) {
      setState(() => message = 'Invalid email format');
    } else if (!validatePassword(password)) {
      setState(() => message = 'Password must be at least 6 characters');
    } else {
      // ✅ ВИПРАВЛЕНО: виводимо стан Switch
      setState(
        () => message =
            'Login successful! Switch is ${isSwitchOn ? "ON" : "OFF"}',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lab 5 - Individual (Switch)')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Поле Email
            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            // Поле Password
            TextField(
              controller: passwordController,
              decoration: const InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(),
              ),
              obscureText: true,
            ),
            const SizedBox(height: 24),

            // ✅ SWITCH (додано!)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Enable feature: '),
                Switch(
                  value: isSwitchOn,
                  onChanged: (value) {
                    setState(() {
                      isSwitchOn = value;
                    });
                  },
                ),
                const SizedBox(width: 8),
                Text(
                  isSwitchOn ? 'ON' : 'OFF',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: isSwitchOn ? Colors.green : Colors.red,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // ✅ Кнопка Login
            ElevatedButton(
              onPressed: handleLogin,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 48),
              ),
              child: const Text('Login'),
            ),
            const SizedBox(height: 20),

            // ✅ Повідомлення
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: message.contains('successful')
                    ? Colors.green[50]
                    : message.contains('Invalid') ||
                          message.contains('Password')
                    ? Colors.red[50]
                    : Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                message.isEmpty ? 'Enter email and password' : message,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: message.contains('successful')
                      ? Colors.green[800]
                      : message.contains('Invalid') ||
                            message.contains('Password')
                      ? Colors.red[800]
                      : Colors.grey[600],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

void main() {
  runApp(const MaterialApp(home: LoginScreen()));
}
