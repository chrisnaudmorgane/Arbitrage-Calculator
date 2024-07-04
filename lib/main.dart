import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

Color couleur1 = Colors.red;
Color couleur2 = Colors.white;
double t = 0.5;
Color fusion = Color.lerp(couleur1, couleur2, t)!;

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final TextEditingController stakeController = TextEditingController();
  final TextEditingController amount_1Controller = TextEditingController();
  final TextEditingController amount_2Controller = TextEditingController();
  final TextEditingController odd_1Controller = TextEditingController();
  final TextEditingController odd_2Controller = TextEditingController();

  String profit = "Profit: ";
  String win = "Win: ";
  String amount1 = "Amount: ";
  String amount2 = "Amount: ";

  Color profitColor = Colors.red;
  Color winColor = Colors.red;
  Color amount1Color = Colors.red;
  Color amount2Color = Colors.red;

  @override
  void initState() {
    super.initState();
    stakeController.addListener(calculateArbitrage);
    odd_1Controller.addListener(calculateArbitrage);
    odd_2Controller.addListener(calculateArbitrage);
  }

  @override
  void dispose() {
    stakeController.dispose();
    odd_1Controller.dispose();
    amount_1Controller.dispose();
    odd_2Controller.dispose();
    amount_2Controller.dispose();
    super.dispose();
  }

  void calculateArbitrage() {
    double stake = double.tryParse(stakeController.text) ?? 0;
    double odd1 = double.tryParse(odd_1Controller.text) ?? 1;
    double odd2 = double.tryParse(odd_2Controller.text) ?? 1;

    double bet1 = (stake * odd2) / (odd1 + odd2);
    double bet2 = stake - bet1;

    double potentialProfit1 = (bet1 * odd1) - stake;
    double potentialProfit2 = (bet2 * odd2) - stake;

    double profitValue = potentialProfit1 > potentialProfit2 ? potentialProfit1 : potentialProfit2;
    double percentage = (profitValue / stake) * 100;

    bool isProfit = profitValue > 0;

    setState(() {
      profit = "Profit: ${percentage.toStringAsFixed(2)}%";
      win = "Win: ${profitValue.toStringAsFixed(2)}";

      profitColor = isProfit ? Colors.green : Colors.red;
      winColor = isProfit ? Colors.green : Colors.red;
      amount1Color = isProfit ? Colors.green : Colors.red;
      amount2Color = isProfit ? Colors.green : Colors.red;

      amount_1Controller.text = bet1.toStringAsFixed(2);
      amount_2Controller.text = bet2.toStringAsFixed(2);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Center(
            child: Text(
              "Arbitrage/Surebet",
              style: TextStyle(
                fontSize: 25,
                color: Colors.red,
              ),
            ),
          ),
          backgroundColor: fusion,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              const Padding(padding: EdgeInsets.only(top: 25)),
              Text(profit, style: GoogleFonts.lobster(textStyle: TextStyle(fontSize: 25, color: profitColor))),
              Padding(padding: EdgeInsets.only(top: 12)),
              Text(win, style: TextStyle(fontSize: 18, color: winColor)),
              const Divider(),
              Row(
                children: [
                  Text("Stake Amount", style: GoogleFonts.acme(textStyle: const TextStyle(fontSize: 25))),
                  const Spacer(),
                  Container(
                    height: 50,
                    width: 160,
                    color: Colors.white,
                    child: TextField(
                      controller: stakeController,
                      textAlign: TextAlign.center,
                      decoration: const InputDecoration(
                        contentPadding: EdgeInsets.all(10),
                        border: OutlineInputBorder(),
                      ),
                      cursorColor: fusion,
                      maxLines: 1,
                      keyboardType: TextInputType.number,
                    ),
                  ),
                ],
              ),
              const Divider(),
              Row(
                children: [
                  Expanded(
                    child: Center(
                      child: Container(
                        height: 50,
                        width: 100,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: Colors.white,
                          border: Border.all(
                            color: Colors.grey,
                            width: 2,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            "Decimal",
                            style: GoogleFonts.acme(textStyle: const TextStyle(fontSize: 15, color: Colors.red)),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const Divider(),
              Row(
                children: [
                  const Padding(padding: EdgeInsets.all(10)),
                  Text(
                    "Odd 1: ",
                    style: GoogleFonts.poppins(textStyle: const TextStyle(fontSize: 12)),
                  ),
                  const Spacer(),
                  SizedBox(
                    height: 50,
                    width: 100,
                    child: TextField(
                      controller: odd_1Controller,
                      textAlign: TextAlign.center,
                      decoration: const InputDecoration(
                        contentPadding: EdgeInsets.all(10),
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    amount1,
                    style: GoogleFonts.poppins(textStyle: TextStyle(fontSize: 12, color: amount1Color)),
                  ),
                  const Spacer(),
                  SizedBox(
                    height: 50,
                    width: 100,
                    child: TextField(
                      controller: amount_1Controller,
                      textAlign: TextAlign.center,
                      decoration: InputDecoration(
                        contentPadding: const EdgeInsets.all(10),
                        border: OutlineInputBorder(
                          borderSide: BorderSide(color: amount1Color),
                        ),
                      ),
                      readOnly: true,
                    ),
                  ),
                  IconButton(
                    onPressed: () => print("click"),
                    icon: const Icon(
                      Icons.delete,
                      size: 30,
                      color: Colors.red,
                    ),
                  ),
                ],
              ),
              const Divider(),
              Row(
                children: [
                  const Padding(padding: EdgeInsets.all(10)),
                  Text(
                    "Odd 2: ",
                    style: GoogleFonts.poppins(textStyle: const TextStyle(fontSize: 12)),
                  ),
                  const Spacer(),
                  SizedBox(
                    height: 50,
                    width: 100,
                    child: TextField(
                      controller: odd_2Controller,
                      textAlign: TextAlign.center,
                      decoration: const InputDecoration(
                        contentPadding: EdgeInsets.all(10),
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    amount2,
                    style: GoogleFonts.poppins(textStyle: TextStyle(fontSize: 12, color: amount2Color)),
                  ),
                  const Spacer(),
                  SizedBox(
                    height: 50,
                    width: 100,
                    child: TextField(
                      controller: amount_2Controller,
                      textAlign: TextAlign.center,
                      decoration: InputDecoration(
                        contentPadding: const EdgeInsets.all(10),
                        border: OutlineInputBorder(
                          borderSide: BorderSide(color: amount2Color),
                        ),
                      ),
                      readOnly: true,
                    ),
                  ),
                  IconButton(
                    onPressed: () => print("click"),
                    icon: const Icon(
                      Icons.delete,
                      size: 30,
                      color: Colors.red,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
