import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:smart_advocate/ViewFeedback.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const user_send_feedback());
}

class user_send_feedback extends StatefulWidget {
  const user_send_feedback({Key? key}) : super(key: key);

  @override
  State<user_send_feedback> createState() => _user_send_feedbackState();
}

class _user_send_feedbackState extends State<user_send_feedback> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: user_send_feedbacks(),
    );
  }
}

class user_send_feedbacks extends StatefulWidget {
  const user_send_feedbacks({Key? key}) : super(key: key);

  @override
  State<user_send_feedbacks> createState() => _user_send_feedbacksState();
}

class _user_send_feedbacksState extends State<user_send_feedbacks> {
  TextEditingController complaint = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Image.asset(
              'assets/ip.jpg',
              height: 200,
              width: 200,
              fit: BoxFit.cover,
            ),
            const Text(
              "Feedback",
              style: TextStyle(
                fontSize: 36,

                color: Color(0xFFCE0505),
                fontWeight: FontWeight.w700,
              ),
            ),
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFFF1F1F1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 8,
                  horizontal: 15,
                ),
                child: Form(
                  key: _formKey,
                  child: TextFormField(
                    controller: complaint,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your Feedback';
                      }
                      return null;
                    },
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      hintText: 'Drop Your Feedback',
                      prefixIcon:
                      Icon(Icons.messenger_outline), // Password icon


                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.red, width: 1.0),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: <Widget>[
                Expanded(
                  child: MaterialButton(
                    color: Color(0xFFCE0505),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(100),
                    ),
                    onPressed: () async {
                      if (_formKey.currentState?.validate() ?? false) {
                        final sh = await SharedPreferences.getInstance();
                        String complaints = complaint.text.toString();
                        String url = sh.getString("url").toString();
                        String lids = sh.getString("lid").toString();

                        var data = await http.post(
                          Uri.parse(url + "/api/user_send_feedback"),
                          body: {
                            'complaint': complaints,
                            'lid': lids,
                          },
                        );
                        var jasondata = json.decode(data.body);
                        String status = jasondata['status'].toString();
                        if (status == "success") {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => user_send_feedbacks(),
                            ),
                          );
                        } else {
                          print("error");
                        }
                      }
                    },
                    child: const Padding(
                      padding: EdgeInsets.all(10.0),
                      child: Text(
                        "send",
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Add your FAB functionality here
          print('Floating Action Button Pressed');
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => Viewfeedback(),
            ),
          );
        },
        child: const Icon(Icons.messenger),
        backgroundColor: const Color(0xFFF82F34),
      ),
    );
  }
}
