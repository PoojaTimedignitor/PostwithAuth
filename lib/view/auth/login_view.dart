import 'package:dummy_provider/view/auth/register_view.dart';
import 'package:dummy_provider/view_model/auth/register_provider.dart';
import 'package:dummy_provider/view_model/auth/login_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {

  @override
  void initState() {
    super.initState();
    Provider.of<LoginProvider>(context, listen: false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        backgroundColor: Colors.blue,
        title: const Text('Login Screen'),
      ),
      body: Consumer<LoginProvider>(
          builder: (context, provider, _){
            return Container(
              padding: const EdgeInsets.all(10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  TextFormField(
                    controller: provider.userController,
                    decoration: InputDecoration(
                        hintText: 'Enter username',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                        )
                    ),
                  ),
                  const SizedBox(height: 10,),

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
                      onPressed: provider.isLoading ? null : ()=> provider.fetchLoginData(context),
                      child: provider.isLoading ? const SizedBox(height: 15, width: 15,child: CircularProgressIndicator(),) : const Text('Login',)
                  ),

                  const SizedBox(height: 10,),

                  InkWell(
                    onTap: (){
                      Navigator.of(context).push(MaterialPageRoute(builder: (context)=> const RegisterView()));
                    },
                    child: RichText(
                        text:  const TextSpan(
                            text: "Don't have account?",style: TextStyle(color: Colors.black87),
                            children: [
                              TextSpan(
                                  text: '  Register', style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)
                              )
                            ]
                        )
                    ),
                  )
                ],
              ),
            );
          }
      )
    );
  }
}
