import 'package:flutter/material.dart';
import 'package:vora/theme/tripify_colors.dart';
import 'package:vora/widgets/tripify_logo.dart';
import 'package:vora/screens/home_screen.dart';


class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32.0),
          child: Column(
            children: [
              const SizedBox(height: 60),
              // Logo
              const Center(
                child: TripifyLogo(size: 100, color: TripifyColors.primary),
              ),
              const SizedBox(height: 48),
              // Title
              const Text(
                "Let's Get Started!",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: TripifyColors.textMain,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                "Your Passport to Adventure Awaits",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: TripifyColors.textLight,
                ),
              ),
              const SizedBox(height: 64),
              // Social Login Buttons
              _SocialLoginButton(
                icon: Icons.g_mobiledata_rounded,
                text: 'Continue with Google',
                onPressed: () {},
                iconColor: Colors.red,
              ),
              const SizedBox(height: 16),
              _SocialLoginButton(
                icon: Icons.apple_rounded,
                text: 'Continue with Apple',
                onPressed: () {},
                iconColor: Colors.black,
              ),
              const SizedBox(height: 16),
              _SocialLoginButton(
                icon: Icons.facebook_rounded,
                text: 'Continue with Facebook',
                onPressed: () {},
                iconColor: Colors.blue[800]!,
              ),
              const SizedBox(height: 16),
              _SocialLoginButton(
                icon: Icons.alternate_email_rounded,
                text: 'Continue with Twitter',
                onPressed: () {},
                iconColor: Colors.lightBlue,
              ),
              const SizedBox(height: 24),
              // Divider
              Row(
                children: [
                  Expanded(child: Divider(color: Colors.grey[200])),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.0),
                    child: Text('OR', style: TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.bold)),
                  ),
                  Expanded(child: Divider(color: Colors.grey[200])),
                ],
              ),
              const SizedBox(height: 24),
              // Email Login Button
              _SocialLoginButton(
                icon: Icons.email_outlined,
                text: 'Continue with Email',
                onPressed: () {
                  _showAdminBypassDialog(context);
                },
                iconColor: TripifyColors.primary,
              ),
              const Spacer(),


              // Footer
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextButton(
                    onPressed: () {},
                    child: const Text('Privacy Policy', style: TextStyle(color: Colors.grey, fontSize: 13)),
                  ),
                  const Text('•', style: TextStyle(color: Colors.grey)),
                  TextButton(
                    onPressed: () {},
                    child: const Text('Terms of Service', style: TextStyle(color: Colors.grey, fontSize: 13)),
                  ),
                ],
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  void _showAdminBypassDialog(BuildContext context) {
    final TextEditingController emailController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Login with Email'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Enter your email to continue.'),
            const SizedBox(height: 16),
            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                hintText: 'email@example.com',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (emailController.text == 'admin@gmail.com') {
                Navigator.pop(context); // Close dialog
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const HomeScreen()),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Invalid admin email for bypass.')),
                );
              }
            },
            child: const Text('Continue'),
          ),
        ],
      ),
    );
  }

}

class _SocialLoginButton extends StatelessWidget {
  final IconData icon;
  final String text;
  final VoidCallback onPressed;
  final Color iconColor;

  const _SocialLoginButton({
    required this.icon,
    required this.text,
    required this.onPressed,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16),
          side: BorderSide(color: Colors.grey[200]!),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: iconColor, size: 28),
            const SizedBox(width: 12),
            Text(
              text,
              style: const TextStyle(
                color: TripifyColors.textMain,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
