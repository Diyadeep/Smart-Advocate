import 'package:flutter/material.dart';
import 'package:smart_advocate/user_home.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class PaymentForm extends StatefulWidget {
  @override
  _PaymentFormState createState() => _PaymentFormState();
  final String case_id, case_fee_amount;

  const PaymentForm({Key? key, required this.case_id, required this.case_fee_amount}) : super(key: key);
}

class _PaymentFormState extends State<PaymentForm> {
  final _formKey = GlobalKey<FormState>();
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  TextEditingController _expiryDateController = TextEditingController();
  TextEditingController _cardholderNameController = TextEditingController();
  TextEditingController _cardNumberController = TextEditingController();
  TextEditingController _cvvController = TextEditingController();
  TextEditingController _amountController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Set the initial value for the Amount TextFormField
    _amountController.text = widget.case_fee_amount;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(
        title: Text('Payment Form'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Payment Details',
                style: TextStyle(
                  fontSize: 20.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 20.0),
              TextFormField(
                controller: _cardholderNameController,
                decoration: InputDecoration(
                  labelText: 'Cardholder Name',
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter Cardholder Name';
                  }
                  return null;
                },
              ),
              SizedBox(height: 10.0),
              TextFormField(
                controller: _cardNumberController,
                decoration: InputDecoration(
                  labelText: 'Card Number',
                ),
                validator: (value) {
                  if (value == null || value.isEmpty || value.length != 16) {
                    return 'Please enter a valid 16-digit Card Number';
                  }
                  return null;
                },
              ),
              SizedBox(height: 10.0),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _expiryDateController,
                      decoration: InputDecoration(
                        labelText: 'Expiration Date (MM/YY)',
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter Expiration Date';
                        }

                        List<String> parts = value.split('/');
                        if (parts.length != 2) {
                          return 'Invalid date format';
                        }

                        int month = int.tryParse(parts[0]) ?? 0;
                        int year = int.tryParse(parts[1]) ?? 0;

                        if (month < 1 || month > 12 || year < DateTime.now().year) {
                          return 'Invalid date';
                        }

                        return null;
                      },
                    ),
                  ),
                  SizedBox(width: 10.0),
                  Expanded(
                    child: TextFormField(
                      controller: _cvvController,
                      decoration: InputDecoration(
                        labelText: 'CVV',
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty || value.length != 3) {
                          return 'Please enter a valid 3-digit CVV';
                        }
                        return null;
                      },
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10.0),
              TextFormField(
                controller: _amountController,
                decoration: InputDecoration(
                  labelText: 'Amount',
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter Amount';
                  }
                  if (double.tryParse(value) == null) {
                    return 'Please enter a valid numeric amount';
                  }
                  return null;
                },
              ),
              SizedBox(height: 20.0),
              ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    final sh = await SharedPreferences.getInstance();
                    String url = sh.getString("url").toString();
                    String lids = sh.getString("lid").toString();

                    var data = await http.post(
                      Uri.parse(url + "/api/user_make_payment"),
                      body: {
                        'case_id': widget.case_id,
                        'case_fee_amount': widget.case_fee_amount,
                        'lid': lids,
                      },
                    );
                    var jasondata = json.decode(data.body);
                    String status = jasondata['status'].toString();
                    if (status == "success") {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => UserHome(),
                        ),
                      );
                    } else {
                      print("error");
                    }
                  }
                },
                child: Text('Pay Now'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
