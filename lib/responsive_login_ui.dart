
import 'package:flutter/material.dart';

class ResponsiveLoginPage extends StatelessWidget {
  const ResponsiveLoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: const Text("Responsive Login UI"),
        backgroundColor: Colors.deepPurple,
        elevation: 0,
      ),
    body:LayoutBuilder(
      builder: (context, constraints) {
        // Breakpoints
        if (constraints.maxWidth < 600) {
          // 📱 Mobile layout
          return const _LoginForm(isWide: false);
        } else {
          // 💻 Tablet/Desktop layout
          return Row(
            children: const [
              Expanded(
                flex: 1,
                child: ColoredBox(
                  color: Colors.deepPurple,
                  child: Center(
                    child: Text(
                      "Welcome\nBack 👋",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: 1,
                child: _LoginForm(isWide: true),
              ),
            ],
          );
        }
      },
    )
    );
  }
}

class _LoginForm extends StatelessWidget {
  final bool isWide;
  const _LoginForm({required this.isWide});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: isWide ? 400 : double.infinity,
        margin: const EdgeInsets.all(20),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(
              blurRadius: 10,
              color: Colors.black26,
              offset: Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (!isWide)
              const Text(
                "Welcome Back 👋",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            const SizedBox(height: 20),

            // Email field
            TextField(
              decoration: InputDecoration(
                labelText: "Email",
                prefixIcon: const Icon(Icons.email),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
            const SizedBox(height: 15),

            // Password field
            TextField(
              obscureText: true,
              decoration: InputDecoration(
                labelText: "Password",
                prefixIcon: const Icon(Icons.lock),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Login button
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              onPressed: () {},
              child: const Text("Login", style: TextStyle(fontSize: 18)),
            ),

            const SizedBox(height: 15),
            TextButton(
              onPressed: () {},
              child: const Text("Forgot Password?"),
            ),
          ],
        ),
      ),
    );
  }
}
