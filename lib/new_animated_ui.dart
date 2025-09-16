// import 'package:flutter/material.dart';

// class AnimatedLoginPage extends StatefulWidget {
//   const AnimatedLoginPage({super.key});

//   @override
//   State<AnimatedLoginPage> createState() => _AnimatedLoginPageState();
// }

// class _AnimatedLoginPageState extends State<AnimatedLoginPage>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _controller;
//   late Animation<double> _scaleAnimation;
//   bool _showForm = false;

//   @override
//   void initState() {
//     super.initState();

//     // Button animation
//     _controller =
//         AnimationController(vsync: this, duration: const Duration(milliseconds: 300));
//     _scaleAnimation = Tween<double>(begin: 1.0, end: 0.9).animate(
//       CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
//     );

//     // Delay to show form
//     Future.delayed(const Duration(milliseconds: 500), () {
//       setState(() {
//         _showForm = true;
//       });
//     });
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final size = MediaQuery.of(context).size;

//     return Scaffold(
//       backgroundColor: Colors.deepPurple[300],
//       body: Center(
//         child: AnimatedContainer(
//           duration: const Duration(milliseconds: 600),
//           curve: Curves.easeOutBack,
//           width: _showForm ? size.width * 0.85 : 100,
//           height: _showForm ? size.height * 0.55 : 100,
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(25),
//             boxShadow: [
//               BoxShadow(
//                 blurRadius: 15,
//                 color: Colors.black.withOpacity(0.2),
//                 offset: const Offset(0, 6),
//               )
//             ],
//           ),
//           child: _showForm
//               ? Padding(
//                   padding: const EdgeInsets.all(24),
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       // Logo
//                       AnimatedOpacity(
//                         opacity: _showForm ? 1 : 0,
//                         duration: const Duration(seconds: 1),
//                         child: const Icon(Icons.lock, size: 64, color: Colors.deepPurple),
//                       ),
//                       const SizedBox(height: 20),

//                       // Email
//                       TextField(
//                         decoration: InputDecoration(
//                           labelText: "Email",
//                           prefixIcon: const Icon(Icons.email),
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(15),
//                           ),
//                         ),
//                       ),
//                       const SizedBox(height: 15),

//                       // Password
//                       TextField(
//                         obscureText: true,
//                         decoration: InputDecoration(
//                           labelText: "Password",
//                           prefixIcon: const Icon(Icons.lock),
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(15),
//                           ),
//                         ),
//                       ),
//                       const SizedBox(height: 25),

//                       // Animated Button
//                       ScaleTransition(
//                         scale: _scaleAnimation,
//                         child: GestureDetector(
//                           onTapDown: (_) => _controller.forward(),
//                           onTapUp: (_) => _controller.reverse(),
//                           onTapCancel: () => _controller.reverse(),
//                           child: Container(
//                             width: double.infinity,
//                             padding: const EdgeInsets.symmetric(vertical: 14),
//                             decoration: BoxDecoration(
//                               color: Colors.deepPurple,
//                               borderRadius: BorderRadius.circular(15),
//                             ),
//                             child: const Center(
//                               child: Text(
//                                 "Login",
//                                 style: TextStyle(
//                                     color: Colors.white,
//                                     fontSize: 18,
//                                     fontWeight: FontWeight.bold),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 )
//               : const SizedBox.shrink(),
//         ),
//       ),
//     );
//   }
// }
