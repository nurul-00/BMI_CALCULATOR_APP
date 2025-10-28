import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';
import 'package:confetti/confetti.dart';
import 'dart:math';

void main() {
  runApp(const FancyBMICalculator());
}

class FancyBMICalculator extends StatelessWidget {
  const FancyBMICalculator({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BMI Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: false),
      home: const BMIScreen(),
    );
  }
}

class BMIScreen extends StatefulWidget {
  const BMIScreen({super.key});

  @override
  State<BMIScreen> createState() => _BMIScreenState();
}

class _BMIScreenState extends State<BMIScreen> {
  final weightController = TextEditingController();
  final heightController = TextEditingController();
  final ConfettiController _confettiController =
  ConfettiController(duration: const Duration(seconds: 2));

  String weightType = "kg";
  String heightType = "cm";
  double bmi = 0.0;
  String message = "Enter your data";
  Color bmiColor = Colors.grey;
  String emoji = "🩶";
  bool showResult = false;

  void calculateBMI() {
    double? weight = double.tryParse(weightController.text);
    double? height = double.tryParse(heightController.text);

    if (weight == null || height == null || weight <= 0 || height <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter valid weight and height!")),
      );
      return;
    }

    double heightMeter;
    if (heightType == "cm") {
      heightMeter = height / 100;
    } else if (heightType == "meter") {
      heightMeter = height;
    } else {
      heightMeter = height * 0.0254;
    }

    double weightKg = (weightType == "lb") ? weight * 0.453592 : weight;
    double calcBMI = weightKg / (heightMeter * heightMeter);

    String msg;
    String icon;
    Color color;

    if (calcBMI < 18.5) {
      msg = "Underweight 😔";
      color = Colors.blueAccent;
      icon = "😔";
    } else if (calcBMI < 25) {
      msg = "You are Healthy 🥰";
      color = Colors.green;
      icon = "🥰";
      _confettiController.play();
    } else if (calcBMI < 30) {
      msg = "Overweight ⚠️";
      color = Colors.orange;
      icon = "⚠️";
    } else {
      msg = "Obese 🚨";
      color = Colors.red;
      icon = "🚨";
    }

    setState(() {
      bmi = calcBMI;
      message = msg;
      bmiColor = color;
      emoji = icon;
      showResult = true;
    });
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF4A90E2), Color(0xFF7B4397)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              Align(
                alignment: Alignment.topCenter,
                child: ConfettiWidget(
                  confettiController: _confettiController,
                  blastDirection: -pi / 2,
                  emissionFrequency: 0.05,
                  numberOfParticles: 20,
                  gravity: 0.3,
                ),
              ),
              SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 20),
                    const Text(
                      "BMI Calculator",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 25),

                    // Weight type
                    const Text("Weight Type",
                        style: TextStyle(fontSize: 18, color: Colors.white)),
                    const SizedBox(height: 5),
                    ToggleButtons(
                      borderRadius: BorderRadius.circular(12),
                      fillColor: Colors.white24,
                      isSelected: [weightType == "kg", weightType == "lb"],
                      onPressed: (index) {
                        setState(() => weightType = index == 0 ? "kg" : "lb");
                      },
                      children: const [
                        Padding(
                            padding: EdgeInsets.symmetric(horizontal: 25),
                            child: Text("KG",
                                style: TextStyle(color: Colors.white))),
                        Padding(
                            padding: EdgeInsets.symmetric(horizontal: 25),
                            child: Text("LB",
                                style: TextStyle(color: Colors.white))),
                      ],
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: weightController,
                      keyboardType: TextInputType.number,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        labelText: "Enter Weight",
                        labelStyle: const TextStyle(color: Colors.white70),
                        filled: true,
                        fillColor: Colors.white10,
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Height type
                    const Text("Height Type",
                        style: TextStyle(fontSize: 18, color: Colors.white)),
                    const SizedBox(height: 5),
                    ToggleButtons(
                      borderRadius: BorderRadius.circular(12),
                      fillColor: Colors.white24,
                      isSelected: [
                        heightType == "cm",
                        heightType == "inch",
                        heightType == "meter"
                      ],
                      onPressed: (index) {
                        setState(() {
                          if (index == 0) heightType = "cm";
                          if (index == 1) heightType = "inch";
                          if (index == 2) heightType = "meter";
                        });
                      },
                      children: const [
                        Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20),
                            child: Text("CM",
                                style: TextStyle(color: Colors.white))),
                        Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20),
                            child: Text("INCH/FEET",
                                style: TextStyle(color: Colors.white))),
                        Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20),
                            child: Text("METER",
                                style: TextStyle(color: Colors.white))),
                      ],
                    ),

                    const SizedBox(height: 10),
                    TextField(
                      controller: heightController,
                      keyboardType: TextInputType.number,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        labelText: "Enter Height",
                        labelStyle: const TextStyle(color: Colors.white70),
                        filled: true,
                        fillColor: Colors.white10,
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                    ),

                    const SizedBox(height: 20),

                    ElevatedButton(
                      onPressed: calculateBMI,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: const Color(0xFF4A90E2),
                        minimumSize: const Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text(
                        "Show The Result",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),

                    const SizedBox(height: 30),

                    AnimatedOpacity(
                      duration: const Duration(milliseconds: 700),
                      opacity: showResult ? 1.0 : 0.0,
                      child: Container(
                        height: 280,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Colors.white.withOpacity(0.9),
                          boxShadow: [
                            BoxShadow(
                              color: bmiColor.withOpacity(0.5),
                              blurRadius: 10,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: SfRadialGauge(
                          enableLoadingAnimation: true,
                          animationDuration: 1000,
                          axes: <RadialAxis>[
                            RadialAxis(
                              minimum: 5,
                              maximum: 40,
                              showTicks: false,
                              axisLineStyle: const AxisLineStyle(
                                  thickness: 0.1, thicknessUnit: GaugeSizeUnit.factor),
                              ranges: <GaugeRange>[
                                GaugeRange(startValue: 5, endValue: 18.5, color: Colors.blueAccent),
                                GaugeRange(startValue: 18.5, endValue: 25, color: Colors.green),
                                GaugeRange(startValue: 25, endValue: 30, color: Colors.orange),
                                GaugeRange(startValue: 30, endValue: 40, color: Colors.red),
                              ],
                              pointers: <GaugePointer>[
                                NeedlePointer(
                                  value: bmi,
                                  needleColor: bmiColor,
                                  knobStyle: KnobStyle(color: bmiColor),
                                ),
                              ],
                              annotations: <GaugeAnnotation>[
                                GaugeAnnotation(
                                  widget: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        "Your BMI is ${bmi.toStringAsFixed(2)}",
                                        style: TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                            color: bmiColor),
                                      ),
                                      const SizedBox(height: 5),
                                      Text(
                                        message,
                                        style: TextStyle(
                                          fontSize: 18,
                                          color: bmiColor,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      Text(emoji, style: const TextStyle(fontSize: 30)),
                                    ],
                                  ),
                                  angle: 90,
                                  positionFactor: 0.75,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
