import 'package:flutter/material.dart';

void main() {
  runApp(const formvalidation());
}
class formvalidation extends StatefulWidget {
  const formvalidation({super.key});

  @override
  State<formvalidation> createState() => _formvalidationState();
}

class _formvalidationState extends State<formvalidation> {
  final _formkey = GlobalKey<FormState>();
  String _name ='';
  String _password ='';
  String _email ='';
  void _submit(){
    if(_formkey.currentState!.validate()){
      _formkey.currentState!.save();
      print('Name=$_name , Emial=$_email, Password=$_password');
    }
  }

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      home: Scaffold(
        appBar:AppBar(title: Text('Form')),
        body: Center(
          child: Form(
            key:_formkey,
            child:Column(
              children: [
                TextFormField(

                  decoration: InputDecoration(
                      labelText: 'Name'
                  ),
                  validator: (value){
                    if(value==null || value.isEmpty){
                      return 'Please try agine';
                    }
                    return null;
                  },
                  onSaved: (value){
                    _name=value!;
                  },
                ),
                 TextFormField(
                 decoration: InputDecoration(
                   labelText: 'email'
                 ),
                   validator: (value){
                   if(value == null || value.isEmpty){
                     return 'Write email';
                   }
                   else if(!RegExp(r"^[a-zA-Z0-9*&%$#@]").hasMatch(value))
                    { return 'please enter valid email';
                   }
                   return null;},
                     onSaved: (value){
                   _email=value!;
        },
        ),
          TextFormField(
               decoration: InputDecoration(
                 labelText: 'password',
               ),
            validator: (value){
                 if(value==null || value.isEmpty){
                   return 'please enter password';
                 }
                 else if(value.length < 9){
                   return 'password should be more 9char';
                 }
                 return null;
            },
            onSaved: (value){
                 _password=value!;
            },
          ),
                ElevatedButton(onPressed: _submit, child: Text('Submit')),
              ],
            ),
          ),

        ),

      ),
    );
  }
}
