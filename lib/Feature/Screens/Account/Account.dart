import 'package:clothes/Core/Resources/MyColor.dart';
import 'package:clothes/Feature/Widgets/Custom_Setting.dart';
import 'package:clothes/Feature/Widgets/Show_Dailog.dart';
import 'package:flutter/material.dart';
class Account extends StatelessWidget {
  const Account({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: SizedBox.shrink(),
        title: const Text(
          "Account",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600, color: Colors.black),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Divider(
            color: Mycolor.secondry,
            thickness: 0.5,
          ),
          SizedBox(height: 20,),
          CustomSetting(content: "My Orders", iccon: Icon(Icons.border_all),),
          SizedBox(height: 20,),
          Divider(
            color: Mycolor.secondry,
            thickness: 8,
          ),
          SizedBox(height: 20,),
          CustomSetting(content: "My Details", iccon: Icon(Icons.person),),
          SizedBox(height: 20,),
          Divider(
            color: Mycolor.secondry,
            thickness: 0.3,
          ),
          SizedBox(height: 20,),
          CustomSetting(content: "Adress Book", iccon: Icon(Icons.home),),
          SizedBox(height: 20,),
          Divider(
            color: Mycolor.secondry,
            thickness: 0.3,
          ),
          SizedBox(height: 20,),
          CustomSetting(content: "FaQS", iccon: Icon(Icons.help_outline),),
          SizedBox(height: 20,),
          Divider(
            color: Mycolor.secondry,
            thickness: 0.3,
          ),
          SizedBox(height: 20,),
          CustomSetting(content: "Help Center", iccon: Icon(Icons.headphones),),
          SizedBox(height: 20,),
          Divider(
            color: Color(0xffE6E6E6),
            thickness: 8,
          ),
          SizedBox(height: 70,),
          Padding(
            padding: const EdgeInsets.only(left: 16),
            child: GestureDetector(
              onTap: (){
                showDialog(
                    context: context,
                    builder: (context) => ShowDialog(),
                );
              },
              child: Row(
                children: [
                  Icon(Icons.logout , color: Colors.red,),
                  SizedBox(width: 5,),
                  Text("Log Out" ,style: TextStyle(color: Colors.red),)
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
