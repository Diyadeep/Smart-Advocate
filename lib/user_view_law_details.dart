import 'package:flutter/material.dart';
import 'package:smart_advocate/user_home.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class view_law extends StatefulWidget {
  @override
  _view_lawState createState() => _view_lawState();
}

class _view_lawState extends State<view_law> {
  List<Map<String, dynamic>> messageData = [];

  _view_lawState() {
    loadMessages();
  }

  Future<void> loadMessages() async {
    try {
      final pref = await SharedPreferences.getInstance();
      // String lid = pref.getString("lid").toString();

      String ip = pref.getString("url") ?? "";
      String categoryUrl = ip + "/api/user_view_law";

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Law Details"),
        backgroundColor: Color(0x54980707),
        // flexibleSpace: Positioned(
        //   child: Image.asset(
        //     'assets/your_image.png', // Replace with the path to your image asset
        //     width: double.infinity,
        //     height: 100.0,
        //     fit: BoxFit.cover,
        //   ),
        // ),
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
                    final title = messageData[index]['title'] ?? 'Unknown';
                    final ipc_code = messageData[index]['ipc_code'];
                    final des = messageData[index]['description'];
                    final penality = messageData[index]['penalty'];
                    return GestureDetector(
                      onTap: () {
                        // _showDetailsPopup(index);
                      },
                      child: Card(
                        elevation: 2.0,
                        margin: EdgeInsets.symmetric(vertical: 8.0),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "title: $title",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              Text(
                                "ipc code :$ipc_code",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              Text(
                                "Details :$des",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              Text(
                                "Penality :$penality",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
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
                context, MaterialPageRoute(builder: (context) => UserHome()));
            return true;
          },
        ),
      ),
    );
  }
}
