import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const TipCalculator(),
    );
  }
}

class TipCalculator extends StatefulWidget {
  const TipCalculator({super.key});

  @override
  State<TipCalculator> createState() => _TipCalculatorState();
}

class _TipCalculatorState extends State<TipCalculator> {

  double billAmount = 0;
  double tipPercentage = 10;
  int people = 1;

  // Calculate tip amount
  double get tipAmount {
    return billAmount * tipPercentage / 100;
  }

  // Calculate total amount
  double get totalAmount {
    return billAmount + tipAmount;
  }

  // Calculate amount per person
  double get perPerson {
    return totalAmount / people;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F4F8),

      appBar: AppBar(
        title: const Text("Tip Calculator"),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            const Text(
              "Bill Amount",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            TextField(
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),

              decoration: const InputDecoration(
                prefixText: "₹ ",
                hintText: "Enter bill amount",
                border: OutlineInputBorder(),
                filled: true,
                fillColor: Colors.white,
              ),

              onChanged: (value) {
                setState(() {
                  billAmount =
                      double.tryParse(value) ?? 0;

                  if (billAmount < 0) {
                    billAmount = 0;
                  }
                });
              },
            ),

            const SizedBox(height: 25),

            const Text(
              "Tip Percentage",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("0%"),
                Text(
                  "${tipPercentage.toInt()}%",
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
                const Text("30%"),
              ],
            ),

            Slider(
              value: tipPercentage,
              min: 0,
              max: 30,
              divisions: 30,
              activeColor: Colors.blue,

              onChanged: (value) {
                setState(() {
                  tipPercentage = value;
                });
              },
            ),

            const SizedBox(height: 20),

            const Text(
              "Split Between People",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                IconButton(
                  onPressed: () {
                    setState(() {
                      if (people > 1) {
                        people--;
                      }
                    });
                  },
                  icon: const Icon(
                    Icons.remove_circle,
                    color: Colors.red,
                    size: 35,
                  ),
                ),

                Text(
                  "$people",
                  style: const TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                IconButton(
                  onPressed: () {
                    setState(() {
                      people++;
                    });
                  },
                  icon: const Icon(
                    Icons.add_circle,
                    color: Colors.green,
                    size: 35,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),

            // Results section

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
              ),

              child: Column(
                children: [

                  resultRow(
                    "Bill Amount",
                    billAmount,
                  ),

                  resultRow(
                    "Tip Amount",
                    tipAmount,
                  ),

                  resultRow(
                    "Total Amount",
                    totalAmount,
                  ),

                  const Divider(),

                  const Text(
                    "Each Person Pays",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    "₹ ${perPerson.toStringAsFixed(2)}",
                    style: const TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget resultRow(String title, double amount) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,

        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 16),
          ),

          Text(
            "₹ ${amount.toStringAsFixed(2)}",
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}