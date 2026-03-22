import 'package:flutter/material.dart';
import 'package:journeyapp/constants/color.dart';

class DetailPage extends StatelessWidget {
  final Map<String, dynamic> city; // Veri parametresi

  const DetailPage({Key? key, required this.city}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgcolor,
      appBar: AppBar(
        backgroundColor: bgcolor,
        title: Center(child: Text(city['name'],style: TextStyle(color: titlecolor,fontWeight: FontWeight.bold,fontSize: 22),)),
        actions: [
          IconButton(onPressed: () {
            
          }, icon: Icon(Icons.search),),
        ],
      ),
    );
  }
}
