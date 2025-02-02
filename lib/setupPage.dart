import 'package:flutter/material.dart';
import 'login/loginPage.dart';
import 'home/homePage.dart';
class setupPage extends StatelessWidget {
  const setupPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 100,),
            Text(
              'Tell us',
              style: TextStyle(
                fontSize: 50,
              ),
            ),
            SizedBox(height: height,),
            Container(
              width: width,
              padding: EdgeInsets.symmetric(vertical: 5),
              alignment: Alignment.centerLeft,
              child: Text('What\'s your name?',
                style: TextStyle(fontSize: fontSize),
              ),
            ), 
              _buildInputField(
              hintText: 'Enter your name ...',
              ),
            SizedBox(height: height,),
              Container(
                width: width,
                padding: EdgeInsets.symmetric(vertical: 5),
                alignment: Alignment.centerLeft,
                child: Text('How old are you?',
                  style: TextStyle(fontSize: fontSize),
                ),
              ),
            
            _buildInputField(
              hintText: 'Enter your age ...',
              ),
            SizedBox(height: 50),
            SizedBox(
              width: width,
              height: height,  
              child: TextButton(
                onPressed: () => {Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Home()),
                )},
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
    );
  }
}
  Widget _buildInputField({required String hintText}) {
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