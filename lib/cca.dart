import "package:flutter/foundation.dart";
import "package:flutter/material.dart";

class CCA extends StatefulWidget {
  const CCA({super.key});
  @override
  createState() => _CCAState();
}

class _CCAState extends State {
  double result = 0.0;
  TextEditingController amount = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(66, 69, 70, 0.812),
      appBar: AppBar(
        title: Text("Currance Converter App"),
        backgroundColor: Color.fromRGBO(66, 69, 70, 0.812),
        foregroundColor: Color.fromRGBO(255, 255, 255, 1),
        centerTitle: true,
        // elevation: 0,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.only(
            top: 0,
            right: 40,
            bottom: 10,
            left: 40,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'INR: ${result.toStringAsFixed(2)}',
                style: TextStyle(
                  color: Color.fromRGBO(236, 227, 227, 1),
                  fontWeight: FontWeight.bold,
                  fontSize: 39,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(
                  top: 0,
                  left: 0,
                  right: 0,
                  bottom: 5,
                ),
                child: TextField(
                  controller: amount,
                  textAlign: TextAlign.start,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(20)),
                    ),
                    hintText: "Enter Amount",
                    prefixIcon: Icon(Icons.monetization_on_outlined),
                    filled: true,
                    fillColor: Color.fromRGBO(255, 255, 255, 0.8),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Color.fromRGBO(92, 235, 114, 1),
                        width: 2,
                        strokeAlign: BorderSide.strokeAlignCenter,
                      ),
                      borderRadius: BorderRadius.all(Radius.circular(20)),
                    ),
                  ),
                  style: TextStyle(height: 1.3),
                  keyboardType: TextInputType.numberWithOptions(decimal: true),
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  if (kDebugMode) {
                    setState(() {
                      result = double.parse(amount.text) * 92;
                    });
                  }
                },
                style: ButtonStyle(
                  elevation: WidgetStateProperty.all(20),
                  backgroundColor: WidgetStateProperty.all(
                    Color.fromRGBO(197, 74, 231, 1),
                  ),
                  foregroundColor: WidgetStateProperty.all(Colors.white70),
                  minimumSize: WidgetStateProperty.all(Size(1.0 / 0.0, 50)),
                  shape: WidgetStatePropertyAll(
                    RoundedRectangleBorder(
                      side: BorderSide.none,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                child: Text("Click Me"),
              ),
            ],
          ),
        ),
      ),
      bottomSheet: Container(
        height: 40,
        width: double.infinity,
        color: Color.fromRGBO(81, 97, 81, 0.612),
        // transform: Matrix4(2, 3, 4, 5, 6, 2, 3, 4, 5, 6, 7, 7, 8, 9, 90, 1),
        child: Center(
          child: Text(
            "Made with ❣️ by Dhanraj !",
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight(800),
              fontFamily: "Playfair Display",
            ),
          ),
        ),
      ),
    );
  }
}

// class CCA extends StatelessWidget {
//   const CCA({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Color.fromRGBO(66, 69, 70, 0.812),
//       appBar: AppBar(
//         title: Text("Currance Converter App"),
//         backgroundColor: Color.fromRGBO(66, 69, 70, 0.812),
//         foregroundColor: Color.fromRGBO(255, 255, 255, 1),
//         centerTitle: true,
//         // elevation: 0,
//       ),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Text(
//               "0",
//               style: TextStyle(
//                 color: Color.fromRGBO(236, 227, 227, 1),
//                 fontWeight: FontWeight.bold,
//                 fontSize: 39,
//               ),
//             ),
//             Padding(
//               padding: EdgeInsets.only(top: 0, right: 40, bottom: 10, left: 40),
//               child: TextField(
//                 textAlign: TextAlign.start,
//                 decoration: InputDecoration(
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.all(Radius.circular(20)),
//                   ),
//                   hintText: "Enter Amount",
//                   prefixIcon: Icon(Icons.monetization_on_outlined),
//                   filled: true,
//                   fillColor: Color.fromRGBO(255, 255, 255, 0.8),
//                   focusedBorder: OutlineInputBorder(
//                     borderSide: BorderSide(
//                       color: Color.fromRGBO(200, 0, 0, 1),
//                       width: 2,
//                       strokeAlign: BorderSide.strokeAlignCenter,
//                     ),
//                     borderRadius: BorderRadius.all(Radius.circular(20)),
//                   ),
//                 ),
//                 style: TextStyle(height: 1.3),
//                 keyboardType: TextInputType.numberWithOptions(decimal: true),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.fromLTRB(40, 0, 40, 0),
//               child: ElevatedButton(
//                 onPressed: () {
//                   if (kDebugMode) {
//                     print("Button Pressed");
//                   }
//                 },
//                 style: ButtonStyle(
//                   elevation: WidgetStateProperty.all(20),
//                   backgroundColor: WidgetStateProperty.all(
//                     Color.fromRGBO(197, 74, 231, 1),
//                   ),
//                   foregroundColor: WidgetStateProperty.all(Colors.white70),
//                   minimumSize: WidgetStateProperty.all(Size(1.0 / 0.0, 50)),
//                   shape: WidgetStatePropertyAll(
//                     RoundedRectangleBorder(
//                       side: BorderSide.none,
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                   ),
//                 ),
//                 child: Text("Click Me"),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
