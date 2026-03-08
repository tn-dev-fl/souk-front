import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Psignup extends StatelessWidget{


  const Psignup({super.key});

  @override
  Widget build(BuildContext context) {
    return
      Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
              child: Column(mainAxisSize: MainAxisSize.min,
                children:[
                  TextFormField(
                  keyboardType: TextInputType.name,
                  decoration: InputDecoration(
                  hintText:"Name",
                  prefixIcon: const Icon(Icons.person),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10.0))),
                    onChanged: ,
              ),
            ]





          ),
        ),
      ));
  }
}