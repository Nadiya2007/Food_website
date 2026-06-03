import 'package:flutter/material.dart';
import 'package:food_app/Database.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       backgroundColor: Colors.black,
       appBar:AppBar(
        backgroundColor: Colors.black,
        leading: Icon(Icons.arrow_back,color:Colors.white),
        title:Text(
          "Cuisines",style:TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        actions:[Icon(Icons.more_vert,color:Colors.white)]
       ) ,
       body: GridView.builder(
        itemCount:Database.itemList.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10),
         itemBuilder: ( context ,index ){
          return ClipRRect(
            child: Container(
              color:Colors.grey[900],
              child:Column(
                children: [
                  Container(
                    height:450,
                    width:double.infinity,
                    decoration:BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      image: DecorationImage(
                        image: AssetImage(Database.itemList[index]["image"]!),
                      fit: BoxFit.cover)
                    ) ,
                  ),
                  SizedBox(height: 8),
                  Text(Database.itemList[index]["title"]!,
                  style: TextStyle(color: Colors.white)),
                  SizedBox(height: 3),
                  Text(Database.itemList[index]["place"]!,
                  style:TextStyle(color: Colors.grey[400])),
                ],
              )
            ),
          );
         }),

      
    );
  }
}