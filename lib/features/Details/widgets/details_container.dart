import 'package:flutter/material.dart';
import 'package:gap/gap.dart';


class detailsContainer extends StatelessWidget {
  const new({
    super.key,
    required this.myiocn,
    required this.myvalue,
    required this.mykey,
  });

  final IconData myiocn;
  final String myvalue;
  final String mykey;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal:  12),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12)
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Column(
            children: [
              Icon(myiocn,
              color: Colors.red,size: 32,),
              Gap(10),
              Text(myvalue,style: TextStyle(
                fontSize: 21,fontWeight: FontWeight.bold
              ),),
               Gap(10),
              Text(mykey,style: TextStyle(
                   fontSize: 14,
                   color:const Color.fromARGB(95, 7, 4, 4) 
              ),)
            ],
          ),
        ),         
      ),
    );
    
  }
}