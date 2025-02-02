import 'package:flutter/material.dart';
import 'firebaseService.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../setupPage.dart';
double height = 35;
double width = 300;
double roundness = 5;
double fontSize = 16;
double spacing = 20;
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                margin: EdgeInsets.symmetric(vertical: 30, horizontal: 100),
                child: Text(
                  'Think it. Make it.\nLog in to your Notion account',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),

              _buildLoginButton(
                icon: Icons.g_mobiledata,
                label: 'Continue with Google',
                color: Colors.white,
                insideColor: Colors.black,
                onPressed: () async {
                  final User? user = await FirebaseService.signInWithGoogle();
                  if (user != null) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => setupPage()),
                      );
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Signed in as ${user.email}')),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Failed to sign in')),
                    );
                  }
                },
              ),

              SizedBox(height: spacing),

              _buildLoginButton(
                icon: Icons.facebook,
                label: 'Continue with Facebook',
                color: Colors.white,
                insideColor: Colors.black,
                onPressed: () {},
              ),

              SizedBox(height: spacing),

              Center(
                child: SizedBox(
                  width: width,
                  child: Divider(
                    color: Colors.grey,
                    thickness: 1,
                  ),
                ),
              ),

              SizedBox(height: spacing),
              Container(
                width: width,
                padding: EdgeInsets.symmetric(vertical: 5),
                alignment: Alignment.centerLeft,
                child: Text(
                  'Email',
                  style: TextStyle(fontSize: fontSize),
                ),
              ),

              _buildInputField(
                hintText: 'Enter your email ...',
              ),

              SizedBox(height: spacing),

              SizedBox(
                width: width,
                height: height,
                child: TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 19, 47, 70),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(roundness),
                    ),
                  ),
                  child: Text(
                    'Continue',
                    style: TextStyle(
                      fontSize: fontSize,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLoginButton({
    required IconData icon,
    required String label,
    required Color color,
    required Color insideColor,
    required VoidCallback onPressed,
  }) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(roundness),
        border: Border.all(
          color: Colors.grey,
          width: 1,
        ),
      ),
      child: TextButton(
        onPressed: onPressed,
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: roundness),
              child: Icon(
                icon,
                color: insideColor,
              ),
            ),
            Expanded(
              child: Center(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: fontSize,
                    color: insideColor,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputField({required String hintText, bool isPassword = false}) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(roundness),
      ),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                style: TextStyle(
                  fontSize: fontSize,
                  ),
                obscureText: isPassword,
                decoration: InputDecoration(
                  hintText: hintText,
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}