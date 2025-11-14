import 'package:flutter/material.dart';
import 'package:percent_indicator/percent_indicator.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  double? bmiValue;
TextEditingController heightController = TextEditingController();
TextEditingController weightController = TextEditingController();

  VoidCallback? get calculteBmi => null;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body:bmiValue==null?buildInputUi():buildOutputUi()),
    );
  }
  Widget buildInputUi() {
    return Column(children: [
      TextField(controller:heightController,
      
      decoration: InputDecoration(hint:Text("Enter height") ) ,),
      TextField(controller:weightController,
      decoration: InputDecoration(hint:Text("Enter weight") ) 
      ),MaterialButton(onPressed:calculateBmi,child:Text("caluculate"))
    ],);
  }

  void calculateBmi() {
    //BMI Formula: weight (kg) / [height (m)]^2
    double h = double.tryParse(heightController.text)!/100;
    double w = double.tryParse(weightController.text)!;
    setState(() { 
      bmiValue = w / (h*h);
    print("BMI : $bmiValue");
      
    });
  }
  Widget buildOutputUi() {
    return Column(
      children: [
        Text("$bmiValue"),
        LinearPercentIndicator(percent:bmiValue!/100),

        MaterialButton(
          color: Colors.black,
          onPressed: checkAnother,
          child: Text("Check Another"),
        )
      ],
    );
  }

  void checkAnother(){
    setState(() {
      heightController.text=" ";
      weightController.text=" ";
      bmiValue=null;
    });
  }
  } 
  
