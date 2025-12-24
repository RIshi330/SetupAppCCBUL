import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:setup_app_ccbul/Database/Database.dart';

class DemoScreen extends StatefulWidget {
  const DemoScreen({super.key});

  @override
  State<DemoScreen> createState() => _DemoScreenState();
}

class _DemoScreenState extends State<DemoScreen> {
  String apiResponse = "Api response will be shown here once the button in clicked !!";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            ElevatedButton(onPressed: () async {
              Database db = Database();
              setState(() {
                apiResponse = "API has been called please wait while the response is being fetched ....";
              });
              await db.getData({
                "parameter_one" : "value of the parameter here"
              }).then((value) {
                setState(() {
                  apiResponse = "API response: $value";
                });
              });

            }, child: Text("Call Api",),),
            Text(apiResponse)
          ],
        ),
      ),
    );
  }
}