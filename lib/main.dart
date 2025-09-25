import "dart:io";

import "package:flutter/material.dart";

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    title: "Simple Interest Calculator App",
    home: SIForm(),
    theme: ThemeData(primaryColor: Colors.indigo, brightness: Brightness.dark),
  ));
}

class SIForm extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _SIFormState();
  }
}

class _SIFormState extends State<SIForm> {
  var _formKey=GlobalKey<FormState>();

  var _currencies = ['Rupees', 'Dollar', 'Pounds'];
  var _currentValue = '';

  @override
  void initState() {
    super.initState();
    _currentValue = _currencies[0];
  }

  final minimumPadding = 5.0;
  TextEditingController principalController = TextEditingController();
  TextEditingController roiController = TextEditingController();
  TextEditingController termController = TextEditingController();
  String displayResult = "";

  @override
  Widget build(BuildContext context) {
    TextStyle textStyle = Theme.of(context).textTheme.titleMedium!;
    return Scaffold(
        // backgroundColor: Colors.black87,
        appBar: AppBar(
          backgroundColor: Colors.indigo,
          title: Text(
            "Simple Interest Calculator",
            style: TextStyle(color: Colors.white),
          ),
        ),
        body: Form(
          key: _formKey,
          child: Padding(
            padding: EdgeInsets.all(minimumPadding * 2),
            child: ListView(
              children: [
                getImageAsset(),
                Padding(
                  padding: EdgeInsets.all(minimumPadding),
                  child: TextFormField(
                    keyboardType: TextInputType.number,
                    controller: principalController,
                    validator: (String? value){
                      if(value == null || value.isEmpty){
                        return "Please enter principal amount";
                      }
                      if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
                        return "Please enter numbers only";
                      }

                      return null;
                    },
                    style: textStyle,
                    decoration: InputDecoration(
                      labelText: 'Principle',
                      hintText: 'Enter Principle e.g. 12000',
                      errorStyle: TextStyle(
                        color: Colors.yellowAccent,
                        fontSize: 15.0
                      ),
                      labelStyle: textStyle,
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(5.0)),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(minimumPadding),
                  child: TextFormField(
                    keyboardType: TextInputType.number,
                    controller: roiController,
                    style: textStyle,
                    validator: (String? value){
                      if(value == null || value.isEmpty){
                        return "Please enter rate of interest";
                      }
                      if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
                        return "Please enter numbers only";
                      }

                      return null;
                    },
                    decoration: InputDecoration(
                      labelText: 'Rate of Interest',
                      hintText: 'In percent',
                      errorStyle: TextStyle(
                        color: Colors.yellowAccent,
                        fontSize: 15.0
                      ),
                      labelStyle: textStyle,
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(5.0)),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(
                      top: minimumPadding, bottom: minimumPadding),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          keyboardType: TextInputType.number,
                          controller: termController,
                          style: textStyle,
                          validator: (String? value){
                            if(value == null || value.isEmpty){
                              return "Please enter time";
                            }
                            if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
                              return "Please enter numbers only";
                            }

                            return null;
                          },
                          decoration: InputDecoration(
                            labelText: 'Term',
                            hintText: 'Time in years',
                            errorStyle: TextStyle(
                              color: Colors.yellowAccent,
                              fontSize: 15.0,
                            ),
                            labelStyle: textStyle,
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(5.0)),
                          ),
                        ),
                      ),
                      Container(
                        width: minimumPadding * 5,
                      ),
                      Expanded(
                          child: DropdownButton<String>(
                        items: _currencies.map((String newValueSelected) {
                          return DropdownMenuItem<String>(
                            value: newValueSelected,
                            child: Text(newValueSelected),
                          );
                        }).toList(),
                        onChanged: (String? newValue) {
                          setState(() {
                            this._currentValue = newValue!;
                          });
                        },
                        value: _currentValue,
                      ))
                    ],
                  ),
                ),
                Padding(
                    padding: EdgeInsets.only(
                        top: minimumPadding, bottom: minimumPadding),
                    child: Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.deepPurple,
                                foregroundColor: Colors.black,
                              ),
                              onPressed: () {
                                setState(() {
                                  if(_formKey.currentState!.validate()){
                                    this.displayResult = _calculateTotalReturns();
                                  }
                                });
                              },
                              child: Text(
                                "Calculate",
                                style: TextStyle(
                                  fontSize: 20.0,
                                ),
                              )),
                        ),
                        Container(
                          width: minimumPadding * 5,
                        ),
                        Expanded(
                          child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.lightGreen,
                                foregroundColor: Colors.white,
                              ),
                              onPressed: () {
                                setState(() {
                                  _reset();
                                });
                              },
                              child: Text(
                                "Reset",
                                style: TextStyle(fontSize: 20.0),
                              )),
                        )
                      ],
                    )),
                Padding(
                  padding: EdgeInsets.all(minimumPadding * 2),
                  child: Text(
                    displayResult,
                    style: textStyle,
                  ),
                )
              ],
            ),
          ),
        ));
  }

  Widget getImageAsset() {
    AssetImage assetImage = AssetImage('images/money.png');
    Image image = Image(
      image: assetImage,
      width: 125.0,
      height: 125.0,
    );
    return Container(
      margin: EdgeInsets.all(minimumPadding * 10),
      child: image,
    );
  }

  String _calculateTotalReturns() {
    double principle = double.parse(principalController.text);
    double rio = double.parse(roiController.text);
    double term = double.parse(termController.text);

    double totalAmmountPayable = (principle * rio * term) / 100;
    String result =
        "After $term years, your investment will be worth $totalAmmountPayable "
        "$_currentValue";
    return result;
  }

  void _reset() {
    principalController.text = "";
    roiController.text = "";
    termController.text = "";
    displayResult = "";
    _currentValue = _currencies[0];
  }
}
