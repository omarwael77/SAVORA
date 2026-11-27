import 'package:flutter/material.dart';



class informRow extends StatelessWidget {

  const new({
    super.key,required this.value,required this.mykey
  });
  final String value;
  final String mykey;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Text(mykey,style: TextStyle(
            fontSize: 15,color: const Color.fromARGB(95, 110, 21, 21)
          ),),
          Text(value,style: TextStyle(
            fontSize: 15,color: Colors.black
          ),)
        ],
      ),
    );
  }
}