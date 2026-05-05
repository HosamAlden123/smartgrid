import 'package:SmartGrid/core/style/repo.dart';
import 'package:flutter/material.dart';

class CustomCard extends StatelessWidget {
  final String data ;
  final String  des ;
  final  Widget  icons ;
  const CustomCard({super.key, required this.data, required this.des, required this.icons});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(10),
      padding: EdgeInsets.all(2),
      width: double.infinity,
      height: 100,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade200,width: 1),
        color: Theme.of(context).colorScheme.surface,
      ),
      child: ListTile(
        title: Text(data,style: Theme.of(context).textTheme.bodyMedium,),
        subtitle:Text(des,style: Theme.of(context).textTheme.titleLarge,) ,
        leading: Container(
          padding: EdgeInsets.all(8),
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            color: StyleRepo.lightBackground.withAlpha(255),
          ),
          child: icons,
        ),
      )
    );
  }
}
