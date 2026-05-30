import 'package:flutter/material.dart';
import 'package:quranapp/calcbutton.dart';

class CalculatorScreen extends StatefulWidget {
  static const String routName = 'calculator';

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String restext = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Calculator"), centerTitle: true),
      body: Column(
        children: [
          Expanded(
            child: Container(
              color: Colors.yellowAccent,
              child: Row(
                children: [Text(restext, style: TextStyle(fontSize: 35))],
              ),
            ),
          ),
          Expanded(
            child: Container(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  CalcButton(text: "7", onButtonClick: onDigitClick),
                  CalcButton(text: "8", onButtonClick: onDigitClick),
                  CalcButton(text: "9", onButtonClick: onDigitClick),
                  CalcButton(text: "x", onButtonClick: onOperateClick),
                ],
              ),
            ),
          ),
          Expanded(
            child: Container(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  CalcButton(text: "4", onButtonClick: onDigitClick),
                  CalcButton(text: "5", onButtonClick: onDigitClick),
                  CalcButton(text: "6", onButtonClick: onDigitClick),
                  CalcButton(text: "/", onButtonClick: onOperateClick),
                ],
              ),
            ),
          ),
          Expanded(
            child: Container(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  CalcButton(text: "1", onButtonClick: onDigitClick),
                  CalcButton(text: "2", onButtonClick: onDigitClick),
                  CalcButton(text: "3", onButtonClick: onDigitClick),
                  CalcButton(text: "+", onButtonClick: onOperateClick),
                ],
              ),
            ),
          ),
          Expanded(
            child: Container(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  CalcButton(text: ".", onButtonClick: onDigitClick),
                  CalcButton(text: "0", onButtonClick: onDigitClick),
                  CalcButton(text: "=", onButtonClick: onEqual),
                  CalcButton(text: "-", onButtonClick: onOperateClick),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void onDigitClick(String text) {
    restext += text;
    setState(() {});
  }

  String num = "";
  String operator = "";

  void onOperateClick(String onClickOperate) {
    if (operator.isEmpty) {
      num = restext;
      operator = onClickOperate;
      restext = "";
    } else {
      String rhs = restext;
      calculate(num, rhs, operator);
      restext = "";
    }
  }

  String calculate(String num, String rhs, String operator) {
    double num1 = double.parse(num);
    double num2 = double.parse(rhs);
    double res = 0.0;
    if (operator == '+') {
      res = num1 + num2;
    } else if (operator == '-') {
      res = num1 - num2;
    } else if (operator == 'x') {
      res = num1 * num2;
    } else if (operator == '/') {
      res = num1 / num2;
    }
    return res.toString();
  }

  void onEqual(String onequal) {
    String rhs = restext;
    restext = calculate(num, rhs, operator);
    num = '';
    operator = '';
    setState(() {});
  }
}
