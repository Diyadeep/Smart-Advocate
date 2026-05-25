import 'package:flutter/material.dart';
import 'package:smart_advocate/User_pay.dart';

import 'package:smart_advocate/user_home.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class user_vmanage_cases extends StatefulWidget {
  @override
  _user_vmanage_casesState createState() => _user_vmanage_casesState();
}

class _user_vmanage_casesState extends State<user_vmanage_cases> {
  List<Map<String, dynamic>> messageData = [];

  _user_vmanage_casesState() {
    loadMessages();
  }

  Future<void> loadMessages() async {
    try {
      final pref = await SharedPreferences.getInstance();
      String lid = pref.getString("lid").toString();
      print(lid);

      String ip = pref.getString("url") ?? "";
      String categoryUrl = ip + "/api/view_manage_cases";

      var data = await http.post(Uri.parse(categoryUrl), body: {'lids': lid});

      var jsonData = json.decode(data.body);
      String status = jsonData['status'];

      if (status == "ok") {
        var rawData = jsonData['data'];

        if (rawData != null && rawData is List) {
          setState(() {
            messageData = List<Map<String, dynamic>>.from(rawData);
          });
        } else {
          // Handle the case when data is null or not a List
        }
      } else {
        // Handle error status if needed
      }
    } catch (e) {
      print("Error loading messages: $e");
      // Handle any errors that occur during the HTTP request.
    }
  }

  void _showAdvocateDetailsDialog(Map<String, dynamic> advocateData) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("View Cases Details"),
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Advocate: ${advocateData['adv_name'] ?? 'Unknown'}"),
              Text("Title: ${advocateData['title'] ?? 'Unknown'}"),
              Text("Case details: ${advocateData['case_description'] ?? 'Unknown'}"),
              Text("Case Date : ${advocateData['case_date'] ?? 'Unknown'}"),
              Text("Police Station : ${advocateData['police_station'] ?? 'Unknown'}"),
              Text("Pincode: ${advocateData['Pincode'] ?? 'Unknown'}"),
              Text("Phone: ${advocateData['Phone'] ?? 'Unknown'}"),
              Text("Case Status: ${advocateData['case_status'] ?? 'Unknown'}"),
              Text("Case Type: ${advocateData['typename'] ?? 'Unknown'}"),
              Text("Case Fee: ${advocateData['case_fee_amount'] ?? 'Unknown'}"),
              SizedBox(height: 16),
              if (advocateData['case_status'].toString() == "pending")
                ElevatedButton(
                  onPressed: () {
                    _viewCaseHistoryDialog(
                      advocateData['case_id'].toString(),
                      advocateData['case_fee_amount'].toString(),
                    );
                  },
                  child: Text("Make Payment"),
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


  void _viewCaseHistoryDialog(String case_id, String case_fee_amount) {
    Navigator.of(context).pop(); // Close the current dialog
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => PaymentForm(case_id: case_id,case_fee_amount:case_fee_amount)),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("View Cases"),
        backgroundColor: Color(0x54980707),
      ),
      body: WillPopScope(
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
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Case Title: ${advocateData['title'] ?? 'Unknown'}",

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
    );
  }
}
