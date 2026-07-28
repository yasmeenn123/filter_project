import 'package:flutter/material.dart';
import 'package:task3/widgets/periodItem.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Bottomsheett extends StatefulWidget {
  const Bottomsheett({super.key});

  @override
  State<Bottomsheett> createState() => _BottomsheettState();
}

class _BottomsheettState extends State<Bottomsheett> {
  String selectedPeriod = 'WK';
  int percentage=5;
  bool isIncreased=true;
  Future<void>loadData()async{
    SharedPreferences sharedPreferences=await SharedPreferences.getInstance();
    setState(() {

      percentage=sharedPreferences.getInt('percentage')??5;
      selectedPeriod=sharedPreferences.getString('selectedPeriod')??'WK';
      isIncreased=sharedPreferences.getBool('isIncreased')??true;



    });


  }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loadData();
  }
  @override
  Widget build(BuildContext context) {
    return SafeArea(
          child: SizedBox(
            height: 555,
            child: Padding(
              padding: const EdgeInsets.all(14.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
              const Text('Stock Performance '),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  TextButton(onPressed: (){
                    setState(() {
                      if(percentage>5) {
                        percentage -= 5;
                        isIncreased = false;
                      }});
                  }, child: Text('-')),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Colors.grey
                        ),
              borderRadius: BorderRadius.circular(14),),
                    child:   Row(
                      mainAxisSize:MainAxisSize.min,
                      children: [
                        Icon(isIncreased?Icons.arrow_upward:Icons.arrow_downward),
                         Text("${percentage}% or Higher"),

                      ],
                    ),
                  ),
                  TextButton(onPressed: (){
                    setState(() {
                      percentage+=5;
                      isIncreased=true;

                    });
                  }, child: Text('+')),

                ],
              ),
              Divider(),
              Text('Time Period'),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [


                          Perioditem(period: 'WK',isSelected:selectedPeriod=='WK', OnTap: () {
                            setState(() {
                              selectedPeriod='WK';
                            });
                          },),
                          Perioditem(period: '30D',isSelected:selectedPeriod=='30D',OnTap: (){
                            setState(() {
                              selectedPeriod='30D';
                            });

                          },),
                          Perioditem(period: '90D',isSelected:selectedPeriod=='90D',OnTap: (){
                            setState(() {
                              selectedPeriod='90D';
                            });

                          },),
                          Perioditem(period: 'Year',isSelected:selectedPeriod=='Year',OnTap: (){
                            setState(() {
                              selectedPeriod='Year';
                            });

                          },),





                        ],
                      ),
                      Divider(),
                      TextButton(onPressed: (){
                        setState(() {
                          isIncreased=true;
                          selectedPeriod='WK';
                          percentage=5;
                        });
                      }, child: Text('Reset')),
                      SizedBox(
                        height: 15,
                      ),
                      ElevatedButton(onPressed: ()async{

                        SharedPreferences sharedPreferences=await SharedPreferences.getInstance();
                        sharedPreferences.setInt('percentage', percentage);
                        sharedPreferences.setString('selectedPeriod', selectedPeriod);
                        sharedPreferences.setBool('isIncreased', isIncreased);print(percentage);
              Navigator.pop(context);
                      }, child: Text('Apply'))

                    ],

                  ),
            ),
          ),
        );
  }
}
