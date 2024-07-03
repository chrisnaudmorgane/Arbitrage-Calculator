import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

Color couleur1 = Colors.red;
Color couleur2 = Colors.white;
double t = 0.5;
Color fusion = Color.lerp(couleur1, couleur2, t)!;

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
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
              Row(
                children: [
                  const Text(
                    "Two Way\n",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () => print('Icon pressed!'),
                    icon: const Icon(
                      Icons.add,
                      color: Colors.blue,
                      size: 30,
                    ),
                  ),
                ],
              ),
              const Divider(),
              Text("Profit: ", style: GoogleFonts.lobster(textStyle: const TextStyle(fontSize: 25))),
              const Text("Win: ", style: TextStyle(fontSize: 18)),
              const Divider(),
              const Padding(padding: EdgeInsets.all(10)),
              Row(
                  children: [
                    Text("Stake Amount",style: GoogleFonts.acme(textStyle: const TextStyle(fontSize: 25))),
                    const Spacer(),
                    Container(
                      height: 50,
                      width: 160,
                      color: Colors.white,
                      child: TextField(
                          textAlign: TextAlign.center,
                          decoration:
                          const InputDecoration(
                              contentPadding:
                              EdgeInsets.all(10),
                              border: OutlineInputBorder()
                          ),
                          cursorColor: fusion,
                          maxLines: 1
                      ),
                    )
                  ]
              ),
              const Padding(padding: EdgeInsets.all(10)),
              const Divider(),
              Row(
                  children: [
                    const Spacer(),
                    Container(
                      height: 50,
                      width:  100,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4.5),
                        color: Colors.white,
                      ),
                      child: Center(
                        child: Text(
                            "Decimal",
                            style: GoogleFonts.acme(textStyle: TextStyle(fontSize: 15, color: Colors.red)),
                            textAlign: TextAlign.center),
                      ),
                    ),
                    const Padding(padding: EdgeInsets.all(15)),
                    Container(
                      height: 50,
                      width:  100,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4.5),
                        color: Colors.white,
                      ),
                      child: Center(
                        child: Text(
                            "American",
                            style: GoogleFonts.acme(textStyle: TextStyle(fontSize: 15, color: Colors.red)),
                            textAlign: TextAlign.center),
                      ),
                    ),
                    const Padding(padding: EdgeInsets.all(15)),
                    Container(
                      height: 50,
                      width:  100,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4.5),
                        color: Colors.white,
                      ),
                      child: Center(
                        child: Text(
                          "Fractional",
                          style: GoogleFonts.acme(textStyle: const TextStyle(fontSize: 15, color: Colors.red)),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    )
                  ]
              ),
              const Divider(),
            ],
          ),
        ),
      ),
    );
  }
}
