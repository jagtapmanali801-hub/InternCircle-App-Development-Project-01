import 'package:flutter/material.dart';

void main() => runApp(const ProfileCardApp());

class ProfileCardApp extends StatelessWidget {
  const ProfileCardApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Profile Card App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF3157D5)),
          scaffoldBackgroundColor: const Color(0xFFF3F6FC),
        ),
        home: const ProfilePage(),
      );
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  static const String personName = 'Manali Jagtap';
  static const String personRole = 'Flutter App Development Intern';
  static const String email = 'manali@example.com';
  static const String phone = '+91 98765 43210';
  static const String location = 'India';

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text('My Profile', style: TextStyle(fontWeight: FontWeight.w800)),
          centerTitle: true,
          backgroundColor: Colors.transparent,
        ),
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth >= 600;
              return Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 520),
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(isWide ? 32 : 24),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(28),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF1D3557).withValues(alpha: 0.08),
                            blurRadius: 28,
                            offset: const Offset(0, 12),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 112,
                            height: 112,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: const LinearGradient(
                                colors: [Color(0xFF5278F5), Color(0xFF243FAD)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              border: Border.all(color: const Color(0xFFE7ECFF), width: 5),
                            ),
                            child: const Text(
                              'MJ',
                              style: TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.w900),
                            ),
                          ),
                          const SizedBox(height: 20),
                          const Text(
                            personName,
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900, color: Color(0xFF172554)),
                          ),
                          const SizedBox(height: 7),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                            decoration: BoxDecoration(color: const Color(0xFFEEF2FF), borderRadius: BorderRadius.circular(30)),
                            child: const Text(
                              personRole,
                              textAlign: TextAlign.center,
                              style: TextStyle(color: Color(0xFF3157D5), fontSize: 12, fontWeight: FontWeight.w700),
                            ),
                          ),
                          const SizedBox(height: 26),
                          const Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              'CONTACT INFORMATION',
                              style: TextStyle(fontSize: 11, letterSpacing: 1.4, fontWeight: FontWeight.w800, color: Color(0xFF8490A8)),
                            ),
                          ),
                          const SizedBox(height: 12),
                          const ContactRow(icon: Icons.email_outlined, label: 'Email address', value: email),
                          const SizedBox(height: 10),
                          const ContactRow(icon: Icons.phone_outlined, label: 'Phone number', value: phone),
                          const SizedBox(height: 10),
                          const ContactRow(icon: Icons.location_on_outlined, label: 'Location', value: location),
                          const SizedBox(height: 24),
                          SizedBox(
                            width: double.infinity,
                            child: FilledButton.icon(
                              onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('This is a profile card demo.'), behavior: SnackBarBehavior.floating),
                              ),
                              icon: const Icon(Icons.person_outline),
                              label: const Text('Profile'),
                              style: FilledButton.styleFrom(
                                backgroundColor: const Color(0xFF3157D5),
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(vertical: 15),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                              ),
                            ),
                          ),
                          const SizedBox(height: 14),
                          const Text(
                            'PROFILE CARD • FLUTTER DEMO',
                            style: TextStyle(color: Color(0xFF9AA4B7), fontSize: 10, letterSpacing: 1.3, fontWeight: FontWeight.w700),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      );
}

class ContactRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const ContactRow({super.key, required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        decoration: BoxDecoration(
          color: const Color(0xFFF7F9FD),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: const Color(0xFFE9EDF5)),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(color: const Color(0xFFE9EEFF), borderRadius: BorderRadius.circular(12)),
              child: Icon(icon, color: const Color(0xFF3157D5), size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: const TextStyle(color: Color(0xFF8993A7), fontSize: 11, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 3),
                  Text(value, softWrap: true, style: const TextStyle(color: Color(0xFF24304A), fontSize: 13, fontWeight: FontWeight.w700)),
                ],
              ),
            ),
          ],
        ),
      );
}
