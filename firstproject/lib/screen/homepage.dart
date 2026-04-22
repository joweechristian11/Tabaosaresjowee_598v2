import 'package:flutter/material.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {

  String title = "Homepage";
  int counter = 0;
  TextEditingController number1 = TextEditingController();
  TextEditingController number2 = TextEditingController();
  double total = 0;

  @override
  void initState() {
    super.initState();
    title = "Simple Calculator";
    number1.text = "0";
    number2.text = "0";
    total = 0;
  }

  void Addnumbers() {
    setState(() {
      total = double.parse(number1.text) + double.parse(number2.text);
    });
  }

  void Subtractnumbers() {
    setState(() {
      total = double.parse(number1.text) - double.parse(number2.text);
    });
  }

  void Multiplynumbers() {
    setState(() {
      total = double.parse(number1.text) * double.parse(number2.text);
    });
  }

  void handleButtonClick() {
    setState(() {
      counter += 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(child: Text(title)),
          Center(child: Text("$counter")),
          // ElevatedButton(
          //   onPressed: handleButtonClick,
          //   style:ElevatedButton.styleFrom(backgroundColor: Colors.red,minimumSize: Size(100, 50)),
          //   child: const Text("Increment counter"),
          // ),

          const SizedBox(height: 20),

          TextField(controller: number1),
          const SizedBox(height: 10),
          TextField(controller: number2),

          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: Addnumbers,
            style:ElevatedButton.styleFrom(backgroundColor: Colors.blue,minimumSize: Size(100, 50)),
            child: const Text("Addition"),
          ), const SizedBox(height: 20,),

          ElevatedButton(
            onPressed: Subtractnumbers,style:ElevatedButton.styleFrom(backgroundColor: Colors.blue,minimumSize: Size(100, 50)),
            child: const Text("Subtraction"),
          ), const SizedBox(height: 20,),

          ElevatedButton(
            onPressed: Multiplynumbers,style:ElevatedButton.styleFrom(backgroundColor: Colors.blue,minimumSize: Size(100, 50)),
            child: const Text("Multiplication"),
          ), const SizedBox(height: 20,),
          

          const SizedBox(height: 20),
          Text(
            "Total is $total",
            style: const TextStyle(fontSize: 20),
          ),
        ],
      ),
    );
  }
}
