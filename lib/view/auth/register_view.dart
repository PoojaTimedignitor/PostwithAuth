import 'package:dummy_provider/view/auth/login_view.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../view_model/auth/register_provider.dart';
import '../home_view.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {

  @override
  void initState() {
    super.initState();
    Future.microtask((){
      Provider.of<RegisterProvider>(context, listen: false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        backgroundColor: Colors.blue,
        title: const Text('Register Screen'),
      ),
      body: Consumer<RegisterProvider>(
          builder: (context, provider, child){
            return Container(
              padding: EdgeInsets.all(10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  TextFormField(
                    controller: provider.nameController,
                    decoration: InputDecoration(
                        hintText: 'Enter name',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                        )
                    ),
                  ),
                  const SizedBox(height: 10,),
                  TextFormField(
                    controller: provider.emailController,
                    decoration: InputDecoration(
                        hintText: 'Enter email',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                        )
                    ),
                  ),
                  SizedBox(height: 10,),

                  TextFormField(
                    controller: provider.userController,
                    decoration: InputDecoration(
                        hintText: 'Enter username',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                        )
                    ),
                  ),
                  SizedBox(height: 10,),

                  TextFormField(
                    controller: provider.passwordController,
                    decoration: InputDecoration(
                        hintText: 'Enter password',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                        )
                    ),
                  ),
                  const SizedBox(height: 20,),


                  ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.blue, foregroundColor: Colors.white),
                      onPressed: provider.isLoading ? null : ()=> provider.fetchRegisterData(context),
                      child: provider.isLoading
                          ? const SizedBox(height: 15, width: 15, child: CircularProgressIndicator(color: Colors.green,))
                          : const Text('Register',),
                  ),

                  const SizedBox(height: 10,),

                  InkWell(
                    onTap: (){
                      Navigator.of(context).push(MaterialPageRoute(builder: (context)=> const LoginView()));
                    },
                    child: RichText(
                        text:  const TextSpan(
                            text: 'Already have register?',style: TextStyle(color: Colors.black87),
                            children: [
                              TextSpan(
                                text: '  Log in', style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
                              )
                            ]
                        )
                    ),
                  )
                ],
              ),
            );
          },
      )
    );
  }
}
