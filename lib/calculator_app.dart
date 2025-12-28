import 'package:flutter/material.dart';

import 'button_values.dart';

class CalculatorApp extends StatefulWidget {
  const CalculatorApp({super.key});

  @override
  State<CalculatorApp> createState() => _CalculatorAppState();
}

class _CalculatorAppState extends State<CalculatorApp> {
  String number = "";
  String operand ="";
  String number1 = "";
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(title: Text("Calculator"),),
      body: ListView(
        padding: EdgeInsets.all(10),
        children: [
          SizedBox(height: height/4,),
          Text("$number$operand$number1".isEmpty?"0":"$number$operand$number1",
            style: TextStyle(fontSize: 40),
            textAlign: TextAlign.end,
          ),
          SizedBox(height: height/85,),
          Wrap(
            //alignment: WrapAlignment.spaceEvenly,
            children: Btn.buttonValues.map((value)=>
                SizedBox(height:height/5,width: width/4,
            child:buildButton(value)),).toList(),
          ),
        ],
      ),
    );
  }

  Widget buildButton(value)
  {
    return Center(
        child: Text(value),
      );

  }
}
