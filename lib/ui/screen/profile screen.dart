import 'package:flutter/material.dart';
import 'package:task_manager/ui/screen/appBar_reuse.dart';

class profilesecreen extends StatefulWidget {
  const profilesecreen({super.key});

  @override
  State<profilesecreen> createState() => _profilesecreenState();
}

class _profilesecreenState extends State<profilesecreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: myappbar(context),
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(35),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SafeArea(
                  child: Text('Update profile', style: TextStyle(fontSize: 40)),
                ),
                _buildphotopicker(),
                SizedBox(height: 15),
                TextFormField(
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(hintText: 'Email'),
                ),
                SizedBox(height: 15),
                TextFormField(
                  decoration: InputDecoration(hintText: 'First name'),
                ),
                SizedBox(height: 10),
                TextFormField(
                  decoration: InputDecoration(hintText: 'Last name'),
                ),
                SizedBox(height: 10),
                TextFormField(
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(hintText: 'Mobile number'),
                ),
                SizedBox(height: 10),
                TextFormField(
                  obscureText: true,
                  decoration: InputDecoration(hintText: 'Password'),
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _onTapNextbutton,
                  child: Icon(Icons.arrow_circle_right_outlined),
                ),

                ///extract methode
              ],
            ),
          ),
        ),
      ),
    );
  }

  Container _buildphotopicker() =>
      Container(
        height: 60,width: double.maxFinite,
        decoration: BoxDecoration(
          color: Colors.white70,


        ),
        child: Row(
          children: [
            Container(
              height: 60,width: 120,
              decoration: BoxDecoration(
                color: Colors.grey,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(10),
                  bottomLeft: Radius.circular(10)
                )
              ),
              alignment: Alignment.center,
              child: Text("photo",style:TextStyle(fontWeight: FontWeight.bold,color: Colors.white) ,),
              
            ),
            SizedBox(width: 15,),
            Text("Select photo",style:TextStyle(fontWeight: FontWeight.bold,color: Colors.black) ,),

          ],
          
        ),
        
      );

  void _onTapNextbutton() {}
}
