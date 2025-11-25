import 'package:dummy_provider/view/auth/login_view.dart';
import 'package:dummy_provider/view/auth/splash_view.dart';
import 'package:dummy_provider/view/show_all_items.dart';
import 'package:dummy_provider/view_model/auth/token_store_provider.dart';
import 'package:provider/provider.dart';
import 'package:flutter/material.dart';

class SplashServices {

  Future<void> checkAuthentication(BuildContext context)async{

    final provider = Provider.of<TokenStoreProvider>(context, listen: false);
    final token = await provider.getToken();

    print('Tokennn Get checkAuthentication : $token');

    if(token != null && token.isNotEmpty){
      await Future.delayed(const Duration(seconds: 10));
      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context)=> const ShowAllItemsView()));
    }else{
      await Future.delayed(const Duration(seconds: 10));
      Navigator.of(context).push(MaterialPageRoute(builder: (context)=> const LoginView()));
    }
  }

}