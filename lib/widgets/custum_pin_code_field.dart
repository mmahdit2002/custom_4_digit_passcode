import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustumPinCodeField extends StatefulWidget {
  const CustumPinCodeField({super.key});

  @override
  State<CustumPinCodeField> createState() => _CustumPinCodeFieldState();
}

class _CustumPinCodeFieldState extends State<CustumPinCodeField> {
  List<bool> digitHasFilled = [
    false,
    false,
    false,
    false,
  ];

  final List<FocusNode> _focusNodes = [
    FocusNode(),
    FocusNode(),
    FocusNode(),
    FocusNode(),
  ];
  final List<TextEditingController> _digitControllers = [
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
  ];
  // String zeroWidthSpace = "\u200b";
  @override
  void dispose() {
    super.dispose();
    for (var f in _focusNodes) {
      f.dispose();
    }
    for (var t in _digitControllers) {
      t.dispose();
    }
  }

  void clearTextFields() {
    for (var tEditController in _digitControllers) {
      tEditController.clear();
    }
  }

  @override
  void initState() {
    super.initState();
  }

  Widget pinDigit(int index, BuildContext context) {
    //change focus listener
    _digitControllers[index].addListener(() {
      if (_focusNodes[index].hasFocus) {
        if (_digitControllers[index].text != "" && !digitHasFilled[index]) {
          digitHasFilled[index] = true;

          if (index != 3) {
            FocusScope.of(context).requestFocus(_focusNodes[index + 1]);
          }
        } else if (_digitControllers[index].text == "" &&
            digitHasFilled[index]) {
          digitHasFilled[index] = false;

          if (index != 0) {
            FocusScope.of(context).requestFocus(_focusNodes[index - 1]);
          }
        }
      }
    });
    // _focusNodes[index].addListener(
    //   () {
    //     if (_focusNodes[index].hasFocus) {}
    //   },
    // );

    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: SizedBox(
        width: 50,
        child: TextField(
          focusNode: _focusNodes[index],
          textAlign: TextAlign.center,
          // maxLength: 13,
          controller: _digitControllers[index],
          keyboardType: TextInputType.number,
          style: const TextStyle(fontFamily: 'IranYekanWeb'),
          decoration: InputDecoration(
            filled: true,
            fillColor: const Color(0xffffffff), //white
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
            ),
          ),
          inputFormatters: [
            LengthLimitingTextInputFormatter(1),
            FilteringTextInputFormatter.digitsOnly,
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // textfield,
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            pinDigit(0, context),
            pinDigit(1, context),
            pinDigit(2, context),
            pinDigit(3, context),
          ],
        ),
      ],
    );
  }
}
