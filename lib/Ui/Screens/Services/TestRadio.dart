import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../Utils/Colors/GeneralColor.dart';

class RadioButtonListExample extends StatefulWidget {
  @override
  _RadioButtonListExampleState createState() => _RadioButtonListExampleState();
}

class _RadioButtonListExampleState extends State<RadioButtonListExample> {
  // List of radio button items
  final List<String> options = ['Option 1', 'Option 2', 'Option 3', 'Option 4'];

  // This will hold the selected value
  String? selectedValue;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Radio Button List Example'),
      ),
      body: ListView.builder(
        itemCount: options.length,
        itemBuilder: (context, index) {
          return RadioListTile<String>(
            activeColor: GeneralColor.appColor,
            title: Text(options[index]),
            value: options[index],
            groupValue: selectedValue,
            onChanged: (value) {
              setState(() {
                selectedValue = value;
              });
            },
          );
        },
      ),
    );
  }
}