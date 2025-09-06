import 'package:flutter/material.dart';

// ignore: must_be_immutable
class SingleRow extends StatelessWidget {
  String title;
  String body;
  String id;
  String userId;
  SingleRow({
    super.key,
    required this.body,
    required this.title,
    required this.id,
    required this.userId,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color.fromARGB(255, 219, 226, 252),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20.0),
          topRight: Radius.circular(20.0),
          bottomLeft: Radius.circular(20.0),
          bottomRight: Radius.circular(20.0),
        ),
        border: Border(
          bottom: BorderSide(width: 2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                  child: Padding(
                padding: const EdgeInsets.all(3.0),
                child: Text("ID: $id"),
              )),
              SizedBox(
                  child: Padding(
                padding: const EdgeInsets.all(3.0),
                child: Text("User ID: $userId"),
              )),
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Text(
              " $title",
              style: const TextStyle(fontSize: 14),
              textAlign: TextAlign.center,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Text(
              "$body",
              style: const TextStyle(fontSize: 10),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
