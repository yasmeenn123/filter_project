import 'package:flutter/material.dart';

import 'bottomSheett.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: Text('Home'),
      ),

      body:Center(
        child: ElevatedButton(onPressed: (){
          showModalBottomSheet(context: context, builder: (context){
            return Bottomsheett();
          });
        }, child: Text('Filter')),
      ) ,
    );
  }
}
