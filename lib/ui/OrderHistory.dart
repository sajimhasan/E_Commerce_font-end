import 'package:flutter/material.dart';

class Orderhistory extends StatefulWidget {
  const Orderhistory({super.key});

  @override
  State<Orderhistory> createState() => _OrderhistoryState();
}

class _OrderhistoryState extends State<Orderhistory> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("You Orders",style: TextStyle(
      fontWeight: FontWeight.w600,
      color: Colors.black
      ),)),
      body: Column(children: [

      Expanded(
        child: ListView.builder(
          itemCount: 3,
          itemBuilder: ( context ,  index){
          return Card(
            child: Container(
              height: 110 ,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                color: Colors.blueGrey,
                borderRadius: BorderRadius.circular(20)
              ),

              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Container(
                      height: double.infinity,
                      width: 300,
                      color: Colors.transparent,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("this is the title hshshgshghhshgsiehoishh su sh. shshbvbshsuhiuiu ,s",style: 
                          TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                          ), overflow: TextOverflow.ellipsis,
                          maxLines: 2,),

                          SizedBox(height: 5,),
                          Text("shopname",style: TextStyle(
                            fontWeight: FontWeight.w500,
                          ),),
                          SizedBox(height: 5,),
                          Text("Order Status: panding",style: TextStyle(
                            fontWeight: FontWeight.w600,
                          ),)
                        ],
                      ),

                    ),
                    Text("quantity:10")
                  ],
                ),
              ),
            ),
          );
        
        }),
      )
  
],
      ),
    );
  }
}
