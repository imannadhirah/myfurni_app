import 'package:flutter/material.dart';
import '../services/api_service.dart';

class EditProfileScreen
extends StatefulWidget{

final String userId;
final Map profile;

const EditProfileScreen({

super.key,
required this.userId,
required this.profile

});

@override
State<EditProfileScreen>
createState()=>
_EditProfileScreenState();
}

class _EditProfileScreenState
extends State<EditProfileScreen>{

late TextEditingController
nameController;

late TextEditingController
phoneController;

late TextEditingController
addressController;

@override
void initState(){

super.initState();

nameController=
TextEditingController(
text:widget.profile["name"]
);

phoneController=
TextEditingController(
text:widget.profile["phone"]
);

addressController=
TextEditingController(
text:widget.profile["address"]
);


 
}

Future<void> save() async {

  if (nameController.text.trim().isEmpty ||
      phoneController.text.trim().isEmpty ||
      addressController.text.trim().isEmpty) {

    ScaffoldMessenger.of(context).showSnackBar(

      const SnackBar(
        content: Text(
          "Please fill in all fields",
        ),
      ),
    );

    return;
  }

  final response =
      await ApiService.updateProfile(

        widget.userId,
        nameController.text.trim(),
        phoneController.text.trim(),
        addressController.text.trim(),
  );

  if (response["message"] ==
      "Profile updated") {

    Navigator.pop(
      context,
      true,
    );

  } else {

    ScaffoldMessenger.of(context)
        .showSnackBar(

      SnackBar(
        content: Text(
          response["message"] ??
              "Update failed",
        ),
      ),
    );
  }
}

@override
Widget build(BuildContext context){

return Scaffold(

appBar:AppBar(

title:
const Text(
"Edit Profile"
),

backgroundColor:
Colors.indigo,

),

body:Padding(

padding:
const EdgeInsets.all(20),

child:Column(

children:[

TextField(
controller:nameController,
decoration:
const InputDecoration(
labelText:"Name"
),
),

const SizedBox(height:16),

TextField(
controller:phoneController,
decoration:
const InputDecoration(
labelText:"Phone"
),
),

const SizedBox(height:16),

TextField(
controller:addressController,
maxLines:3,
decoration:
const InputDecoration(
labelText:"Address"
),
),

const SizedBox(height:30),

SizedBox(

width:double.infinity,

child:ElevatedButton(

onPressed:save,

style:
ElevatedButton.styleFrom(
backgroundColor:
Colors.indigo
),

child:
const Text(

"Save",

style:TextStyle(
color:Colors.white
),

),
),
)
],
),
),
);
}
}