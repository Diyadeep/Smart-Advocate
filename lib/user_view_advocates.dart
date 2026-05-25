import 'package:flutter/material.dart';
import 'package:smart_advocate/chat.dart';
import 'package:smart_advocate/user_home.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

// import 'package:url_launcher/url_launcher.dart';


class view_advocates extends StatefulWidget {
  @override
  _view_advocatesState createState() => _view_advocatesState();
}

class _view_advocatesState extends State<view_advocates> {
  List<Map<String, dynamic>> messageData = [];

  _view_advocatesState() {
    loadMessages();
  }

  Future<void> loadMessages() async {
    try {
      final pref = await SharedPreferences.getInstance();
      // String lid = pref.getString("lid").toString();

      String ip = pref.getString("url") ?? "";
      String categoryUrl = ip + "/api/user_view_advocates";

      var data = await http.post(Uri.parse(categoryUrl), body: {});

      var jsonData = json.decode(data.body);
      String status = jsonData['status'];

      if (status == "ok") {
        setState(() {
          messageData = List<Map<String, dynamic>>.from(jsonData['data']);
        });
      } else {
        // Handle error status if needed
      }
    } catch (e) {
      print("Error loading messages: $e");
      // Handle any errors that occur during the HTTP request.
    }
  }
  // void _showAdvocateDetailsDialog(Map<String, dynamic> advocateData) {
  //   showDialog(
  //     context: context,
  //     builder: (BuildContext context) {
  //       return AlertDialog(
  //         title: Text("Advocate Details"),
  //         content: Column(
  //           crossAxisAlignment: CrossAxisAlignment.start,
  //           mainAxisSize: MainAxisSize.min,
  //           children: [
  //             Text("Advocate: ${advocateData['adv_name'] ?? 'Unknown'}"),
  //             Text("Qualification: ${advocateData['qualification'] ?? 'Unknown'}"),
  //             Text("Gender: ${advocateData['gender'] ?? 'Unknown'}"),
  //             Text("Phone: ${advocateData['phone'] ?? 'Unknown'}"),
  //             Text("Email: ${advocateData['email'] ?? 'Unknown'}"),
  //             Text("House Name: ${advocateData['house_name'] ?? 'Unknown'}"),
  //             Text("Place: ${advocateData['place'] ?? 'Unknown'}"),
  //             Text("avd_id: ${advocateData['adv_id'] ?? 'Unknown'}"),
  //             SizedBox(height: 16),  // Add spacing
  //             ElevatedButton(
  //               onPressed: () {
  //                 // Navigate to the case history screen
  //                 _viewCaseHistoryDialog(
  //
  //                 );
  //               },
  //               child: Text("View Case History"),
  //             ),
  //             ElevatedButton(
  //               onPressed: () {
  //                 // Navigate to the case history screen
  //                 _viewCaseHistoryDialog1(
  //
  //                 );
  //               },
  //               child: Text("View Contact Details"),
  //             ),
  //
  //           ],
  //         ),
  //         actions: [
  //           TextButton(
  //             onPressed: () {
  //               Navigator.of(context).pop();
  //             },
  //             child: Text("Close"),
  //           ),
  //         ],
  //       );
  //     },
  //   );
  // }
  //
  // void _viewCaseHistoryDialog() {
  //   Navigator.of(context).pop(); // Close the current dialog
  //   Navigator.push(
  //     context,
  //     MaterialPageRoute(builder: (context) => view_case_histroy()),
  //   );
  // }


  void _showAdvocateDetailsDialog(Map<String, dynamic> advocateData) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Advocate Details"),
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Advocate: ${advocateData['adv_name'] ?? 'Unknown'}"),
              Text("Qualification: ${advocateData['qualification'] ?? 'Unknown'}"),
              Text("Gender: ${advocateData['gender'] ?? 'Unknown'}"),
              Text("Phone: ${advocateData['phone'] ?? 'Unknown'}"),
              Text("Email: ${advocateData['email'] ?? 'Unknown'}"),
              Text("House Name: ${advocateData['house_name'] ?? 'Unknown'}"),
              Text("Place: ${advocateData['place'] ?? 'Unknown'}"),
              Text("avd_id: ${advocateData['adv_id'] ?? 'Unknown'}"),
              SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context); // Close the current dialog
                  // Navigate to the next page with tech_id
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ChatPage(techId: advocateData['login_id']),
                    ),
                  );
                },
                child: Text("Chat"),
              ),
            ],

          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text("Close"),
            ),
          ],
        );
      },
    );
  }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Advocates"),
        backgroundColor: Color(0x54980707),

      ),


        body: Container(

          // color:  Color(0xFFBCA0E5), // Set your desired background color here for the body


          child: WillPopScope(
        child: SafeArea(
          child: Stack(
            children: [
              // Inside the ListView.builder
              ListView.builder(
                itemCount: messageData.length,
                itemBuilder: (BuildContext context, int index) {
                  final advocateData = messageData[index];
                  return GestureDetector(
                    onTap: () {
                      _showAdvocateDetailsDialog(advocateData);
                    },
                    child: Card(
                      elevation: 2.0,
                      margin: EdgeInsets.symmetric(vertical: 8.0),
                      color: Color(0x54980707),

                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Advocate: ${advocateData['adv_name'] ?? 'Unknown'}",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            // Include other details as needed
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
        onWillPop: () async {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => UserHome()),
          );
          return true;
        },
      ),

        ),
    );
  }
}


// NextPage widget that receives techId as a parameter
class NextPage extends StatelessWidget {
  final int techId;

  const NextPage({Key? key, required this.techId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFFD2AD4E),
        title: Text("Next Page"),
      ),
      body: Center(
        child: Text("Tech ID: $techId"),
      ),
    );
  }
}