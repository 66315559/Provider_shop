import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_provider_shop/providers/user_profile_provider.dart';

class EditUserScreen extends StatefulWidget {
  static const routeName = '/edit-user';

  const EditUserScreen({super.key});

  @override
  State<EditUserScreen> createState() => _EditUserScreenState();
}

class _EditUserScreenState extends State<EditUserScreen> {
  late final TextEditingController _username;
  final _fromKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _username = TextEditingController(
      text: context.read<UserProfileProvider>().username,
    );
  }

  @override
  void dispose() {
    _username.dispose();
    super.dispose();
  }

  void saveForm(){
    if(_fromKey.currentState!.validate()){
      context.read<UserProfileProvider>().changeUsername(_username.text);
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('แก้ไขชื่อผู้ใช้'),
        actions: [
          IconButton(
            onPressed: saveForm, 
            icon: const Icon(Icons.save)
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _fromKey,
          child: TextFormField(
            controller: _username,
            decoration: const InputDecoration(
              labelText: 'ชื่อผู้ใช้',
            ),
            textInputAction: TextInputAction.done,
            onFieldSubmitted: (_) => saveForm(),
            validator: (value){
              if(value == null || value.isEmpty){
                return 'กรุณาป้อนชื่อผู้ใช้';
              }
              return null;
            },
          ),
        ),
      ),
    );
  }
}
