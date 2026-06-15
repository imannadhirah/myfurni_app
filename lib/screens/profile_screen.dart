import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'edit_profile_screen.dart';
import 'login_screen.dart';
class ProfilePageScreen extends StatefulWidget {

final String userId;

const ProfilePageScreen({
super.key,
required this.userId
});

@override
State<ProfilePageScreen> createState() =>
_ProfilePageScreenState();
}

class _ProfilePageScreenState
extends State<ProfilePageScreen>{

Map<String,dynamic>? profile;

bool isLoading=true;

@override
void initState(){

super.initState();

fetchProfile();

}

Future<void> fetchProfile() async{

final data=
await ApiService.getProfile(
widget.userId
);

setState((){

profile=data;
isLoading=false;

});

}

@override
Widget build(BuildContext context){

return Scaffold(

backgroundColor: Colors.grey[200],

body:isLoading

?const Center(
child:CircularProgressIndicator()
)

:SafeArea(

child:Padding(

padding:
const EdgeInsets.symmetric(
horizontal:24
),

child:Column(

children:[

Row(

mainAxisAlignment:
MainAxisAlignment.spaceBetween,

children:[

const Text(

"My Profile",

style:TextStyle(

fontSize:32,
fontWeight:FontWeight.bold,
color:Colors.indigo

),
),

ElevatedButton(

onPressed:() async {

final updated=
await Navigator.push(

context,

MaterialPageRoute(

builder:(_)=>
EditProfileScreen(

userId:
widget.userId,

profile:
profile!,

),
),
);

if(updated==true){

fetchProfile();

}

},

style:
ElevatedButton.styleFrom(

backgroundColor:
Colors.indigo

),

child:const Text(

"Edit",

style:TextStyle(
color:Colors.white
),

),
)
],
),

const SizedBox(height:30),

CircleAvatar(

radius:60,

backgroundColor:
Colors.white,

child:Icon(

Icons.person,
size:50,
color:Colors.grey

),
),

const SizedBox(height:40),

Container(

padding:
const EdgeInsets.all(20),

decoration:BoxDecoration(

color:Colors.indigo,

borderRadius:
BorderRadius.circular(30)

),

child:Column(

children:[

_detailRow(
"Name",
profile!["name"]??""
),

const SizedBox(height:16),

_detailRow(
"Email",
profile!["email"]??""
),

const SizedBox(height:16),

_detailRow(
"Phone",
profile!["phone"]??""
),

const SizedBox(height:16),

_detailRow(
"Address",
profile!["address"]??""
),

],
),
),
const Spacer(),

SizedBox(

  width: double.infinity,
  height: 55,

  child: ElevatedButton.icon(

    onPressed: () {

      Navigator.pushAndRemoveUntil(

        context,

        MaterialPageRoute(
          builder: (_) => const LoginScreen(),
        ),

        (route) => false,
      );
    },

    style: ElevatedButton.styleFrom(

      backgroundColor: Colors.red,

      shape: RoundedRectangleBorder(

        borderRadius:
            BorderRadius.circular(14),
      ),
    ),

    icon: const Icon(
      Icons.logout,
      color: Colors.white,
    ),

    label: const Text(

      "Log Out",

      style: TextStyle(

        color: Colors.white,
        fontWeight: FontWeight.bold,
        fontSize: 16,
      ),
    ),
  ),
),

const SizedBox(height:20),

],
),
),
),
);
}
}

Widget _detailRow(
String title,
String value
){

return Row(

crossAxisAlignment:
CrossAxisAlignment.start,

children:[

SizedBox(

width:90,

child:Text(

title,

style:const TextStyle(

color:Colors.white70

),
),
),

Expanded(

child:Text(

value,

style:const TextStyle(

color:Colors.white,
fontWeight:
FontWeight.bold

),
),
)
],
);
}