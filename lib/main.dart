import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MaterialApp(
    home: MyWidget(),
  ));
}

class MyWidget extends StatefulWidget {
  const MyWidget({super.key});

  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  int numb1 = 0;
  int numb2 = 0;
  String operation = "";
  String result = "";

  void calculate() {
    switch (operation) {
      case "+":
        result = (numb1.toDouble() + numb2.toDouble()).toString();
        break;
      case "-":
        result = (numb1.toDouble() - numb2.toDouble()).toString();
        break;
      case "*":
        result = (numb1.toDouble() * numb2.toDouble()).toString();
        break;
      case "/":
        if (numb2 != 0) {
          result = (numb1.toDouble() / numb2.toDouble()).toString();
        } else {
          result = ":(";
        }
        break;
      case "%":
        if (numb2 != 0) {
          result = (numb1.toDouble() % numb2.toDouble()).toString();
        } else {
          result = ":(";
        }
        break;
      case "^":
        result = pow(numb1.toDouble(), numb2.toDouble()).toString();
        break;
      default:
        result = "";
        print("Unknown operation");
    }
  }

  @override
  Widget build(BuildContext context) {
    calculate();
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(100.0),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(20.0),
            bottomRight: Radius.circular(20.0),
          ),
          child: AppBar(
            backgroundColor: Colors.blue,
            title: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // First line: numbers + operation
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(numb1.toString()),
                    const SizedBox(width: 5),
                    Text(operation),
                    const SizedBox(width: 5),
                    Text(numb2.toString()),
                  ],
                ),
                const SizedBox(height: 5),
                // Second line: result
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("="),
                    const SizedBox(width: 5),
                    Text(
                      result.toString(),
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            centerTitle: true,
          ),
        ),
      ),
      body: Column(
        children: [
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              TextButton(
                style: TextButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 2, 6, 255),
                  foregroundColor: Colors.white,
                  shape: CircleBorder(),
                  padding: const EdgeInsets.all(1),
                ),
                onPressed: () {
                  setState(() {
                    numb1++;
                  });
                },
                child: const Text("+"),
              ),
              TextButton(
                style: TextButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 2, 6, 255),
                  foregroundColor: Colors.white,
                  shape: CircleBorder(),
                  padding: const EdgeInsets.all(1),
                ),
                onPressed: () {
                  setState(() {
                    numb2++;
                  });
                },
                child: const Text("+"),
              ),
            ],
          ),
          SizedBox(height: 5),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              TextButton(
                style: TextButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 2, 6, 255),
                  foregroundColor: Colors.white,
                  shape: CircleBorder(),
                  padding: const EdgeInsets.all(1),
                ),
                onPressed: () {
                  setState(() {
                    numb1--;
                  });
                },
                child: const Text("-"),
              ),
              TextButton(
                style: TextButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 2, 6, 255),
                  foregroundColor: Colors.white,
                  shape: CircleBorder(),
                  padding: const EdgeInsets.all(1),
                ),
                onPressed: () {
                  setState(() {
                    numb2--;
                  });
                },
                child: const Text("-"),
              ),
            ],
          ),
          const SizedBox(height: 50),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              TextButton(
                onPressed: () {
                  setState(() {
                    operation = "+";
                    calculate();
                  });
                },
                child: const Text("+ Addition"),
              ),
              TextButton(
                onPressed: () {
                  setState(() {
                    operation = "-";
                    calculate();
                  });
                },
                child: const Text("- Subtract"),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              TextButton(
                onPressed: () {
                  setState(() {
                    operation = "*";
                    calculate();
                  });
                },
                child: const Text("* Multiply"),
              ),
              TextButton(
                onPressed: () {
                  setState(() {
                    operation = "/";
                    calculate();
                  });
                },
                child: const Text("/ Divide"),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              TextButton(
                onPressed: () {
                  setState(() {
                    operation = "%";
                    calculate();
                  });
                },
                child: const Text("% Modulus"),
              ),
              TextButton(
                onPressed: () {
                  setState(() {
                    operation = "^";
                    calculate();
                  });
                },
                child: const Text("^ Exponentiation"),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextButton(
                style: TextButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 2, 6, 255),
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  setState(() {
                    numb1 = 0;
                    numb2 = 0;
                    operation = "";
                    result = "";
                  });
                },
                child: Row(
                  children: [
                    const Text("Reset"),
                    const SizedBox(width: 0),
                    Image.asset(
                      'calculator.gif',
                      width: 64,
                      height: 64,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
