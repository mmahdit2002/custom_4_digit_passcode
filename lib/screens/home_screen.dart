import 'package:flutter/material.dart';
import 'package:fluttertest/screens/data-list-screen.dart';
import 'package:fluttertest/screens/pin_code_screen.dart';
import 'package:fluttertest/widgets/animation.dart';
// import 'package:fluttertest/widgets/custum_pin_code_field.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.title});
  final String title;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;
    final double screenWidth = MediaQuery.of(context).size.width;
    ButtonStyle alertDialogButtonStyle = OutlinedButton.styleFrom(
      foregroundColor: const Color(0xff6B87FF),
      backgroundColor: Colors.white,
      textStyle: const TextStyle(
        fontSize: 18,
        fontFamily: "IranYekanWeb",
        fontWeight: FontWeight.normal,
      ),
      minimumSize: Size(screenWidth * 0.8, screenHeight * 0.07),
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25),
          side: const BorderSide(color: Color(0xff6B87FF))),
    );
    Widget pageButton(void Function() buttonAction, String buttonText) {
      return Center(
        child: ElevatedButton(
          onPressed: () {
            buttonAction();
          },
          style: alertDialogButtonStyle,
          child: Text(
            buttonText,
            style: const TextStyle(color: Color(0xff6B87FF)),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 80,
        shape: const ContinuousRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomRight: Radius.circular(60.0),
            bottomLeft: Radius.circular(60.0),
          ),
        ),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Center(
            child: Text(
          widget.title,
          style: const TextStyle(color: Colors.white),
        )),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.only(
                    top: 35, bottom: 35, left: 40, right: 40),
                child: Container(
                  decoration: const BoxDecoration(
                    color: Color.fromARGB(255, 232, 237, 255),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(15.0),
                      topRight: Radius.circular(15.0),
                      bottomLeft: Radius.circular(15.0),
                      bottomRight: Radius.circular(15.0),
                    ),
                  ),
                  child: const Padding(
                    padding: EdgeInsets.all(10.0),
                    child: Text(
                      "Hello, thank you for giving me a chance to introduce myself. I hope I was able to make the best use of the opportunity you gave me and I hope you like the application I made to my taste...",
                      style: TextStyle(color: Colors.grey, fontSize: 15),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(
                    top: 0, bottom: 10, left: 20, right: 20),
                child: pageButton(
                  () {
                    Navigator.of(context).push(
                      AppAnimation.animationModel1(
                        const DataListScreen(
                          title: "Data Screen",
                        ),
                      ),
                    );
                  },
                  "Data Screen",
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(
                    top: 10, bottom: 20, left: 20, right: 20),
                child: pageButton(
                  () {
                    Navigator.of(context).push(
                      AppAnimation.animationModel1(
                          const PinCodeScreen(title: "Pin Code Screen")),
                    );
                  },
                  "Pin Code Screen",
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
