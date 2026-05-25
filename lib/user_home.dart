
import 'package:smart_advocate/User_pay.dart';
import 'package:smart_advocate/chat.dart';
import 'package:smart_advocate/login.dart';
import 'package:flutter/material.dart';
import 'package:smart_advocate/user_send_complaint.dart';
import 'package:smart_advocate/user_send_feedback.dart';
import 'package:smart_advocate/user_view_advocates.dart';
import 'package:smart_advocate/user_view_law_details.dart';
import 'package:smart_advocate/view_manage_cases.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: UserHome(),
    );
  }
}

class UserHome extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: 400,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 350,
              height: 250,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/ip.jpg'), // replace with your image path
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.only(left: 24, right: 20),
                  child: GridView.count(
                    crossAxisCount: 2,
                    childAspectRatio: 1.0,
                    mainAxisSpacing: 12.0,
                    crossAxisSpacing: 12.0,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    children: [
                      buildCard(context, "laws", "Law Details", Icons.layers),
                      buildCard(context, "complaint", "Complaint", Icons.messenger),
                      buildCard(context, "case_details", "Case Details", Icons.calendar_view_day_outlined),
                      buildCard(context, "advocate", "Advocates", Icons.person_pin),
                      buildCard(context, "feedback", "Feedback", Icons.feed),
                      buildCard(context, "logout", "logout", Icons.exit_to_app),
                      // buildCard(context, "PaymentForm", "PaymentForm", Icons.exit_to_app),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildCard(BuildContext context, String id, String title, IconData iconData) {
    return Card(
      elevation: 15,
      color: Colors.white, // Set card background color to white

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: InkWell(
        onTap: () {
          if (id == "laws") {
            // Navigate to user profile page
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => view_law()),
            );
          }
          else if (id == "complaint") {
            // Navigate to user profile page
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => user_send_complaint()),
            );
          }
          else if (id == "case_details") {
            // Navigate to user profile page
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => user_vmanage_cases()),
            );
          }
          else if (id == "advocate") {
            // Navigate to user profile page
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => view_advocates()),
            );
          }

          else if (id == "feedback") {
            // Navigate to user profile page
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => user_send_feedback()),
            );
          }
          // else if (id == "PaymentForm") {
          //   // Navigate to user profile page
          //   Navigator.push(
          //     context,
          //     MaterialPageRoute(builder: (context) => PaymentForm()),
          //   );
          // }
          else if (id == "logout") {
            // Navigate to user profile page
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Login()),
            );
          }
          else {
            // Handle other card taps
          }
        },
        child: Padding(
          padding: EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                iconData,
                size: 80,
                color: Color(0xFFCE0505),
              ),
              SizedBox(height: 8),
              Text(
                title,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}


