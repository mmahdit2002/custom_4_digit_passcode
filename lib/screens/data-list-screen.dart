import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertest/BLoC/fetches_data_bloc.dart';
import 'package:fluttertest/widgets/list_row.dart';
import 'package:http/http.dart' as http;

class DataListScreen extends StatefulWidget {
  const DataListScreen({
    super.key,
    required this.title,
  });
  final String title;

  @override
  State<DataListScreen> createState() => _DataListScreenState();
}

class _DataListScreenState extends State<DataListScreen> {
  // ignore: non_constant_identifier_names
  final List<List<String>> _Data = [];

  void getData() async {
    BlocProvider.of<FetchesDataBloc>(context).add(ErrorEvent.FetchDataLoading);
    final response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/posts'),
      headers: <String, String>{},
    );
    if (response.statusCode != 200) {
      BlocProvider.of<FetchesDataBloc>(context).add(ErrorEvent.FetchDataError);
      print('Failed to load data, status code: $response.statusCode');
      return;
    } else if (response.statusCode == 200) {
      dynamic data = json.decode(response.body);
      setState(() {
        for (int i = 0; i < data.length; i++) {
          _Data.add(
            [
              data[i]["id"].toString(),
              data[i]["userId"].toString(),
              data[i]["title"].toString(),
              data[i]["body"].toString(),
            ],
          );
        }
      });

      BlocProvider.of<FetchesDataBloc>(context)
          .add(ErrorEvent.FetchDataSuccess);
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    getData();
  }

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;
    final double screenWidth = MediaQuery.of(context).size.width;
    // ignore: non_constant_identifier_names
    final List<Widget> Rows = _Data.map(
      (itam) => BlocBuilder<FetchesDataBloc, String>(
        // bloc: FetchesDataBloc('Loading...'),
        builder: (context, state) => SizedBox(
          height: screenHeight * 0.25,
          width: screenWidth * 0.92,
          child: Padding(
            padding: const EdgeInsets.all(4.0),
            child: SingleRow(
              body: _Data[_Data.indexOf(itam)][3],
              title: _Data[_Data.indexOf(itam)][2],
              id: _Data[_Data.indexOf(itam)][0],
              userId: _Data[_Data.indexOf(itam)][1],
            ),
          ),
        ),
      ),
    ).toList();

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 80,
        centerTitle: true,
        shape: const ContinuousRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomRight: Radius.circular(60.0),
            bottomLeft: Radius.circular(60.0),
          ),
        ),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(
          widget.title,
          style: const TextStyle(color: Colors.white),
        ),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Padding(
                  padding: const EdgeInsets.all(10),
                  child: BlocBuilder<FetchesDataBloc, String>(
                    builder: (context, state) => Text(state),
                  )),
              ...Rows,
            ],
          ),
        ),
      ),
    );
  }
}
