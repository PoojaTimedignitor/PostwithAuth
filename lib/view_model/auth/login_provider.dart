
import 'package:dummy_provider/view_model/auth/token_store_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../services/api_services.dart';
import '../../view/show_all_items.dart';

class LoginProvider extends ChangeNotifier{

  bool _isLoading = false;

  bool showNameError = false;
  bool showEmailError = false;
  bool showUsernameError = false;
  bool showPasswordError = false;

  ApiServices services = ApiServices();

  final TextEditingController _userNameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  get isLoading => _isLoading;

  TextEditingController get userController => _userNameController;
  TextEditingController get passwordController => _passwordController;


  void setLoading(bool value){
    _isLoading = value;
    notifyListeners();
  }

  bool validateField(){
    showUsernameError = userController.text.trim().isEmpty;
    showPasswordError = passwordController.text.trim().isEmpty;
    notifyListeners();
    return (
        showUsernameError || showPasswordError
    );
  }


  Future<bool?>fetchLoginData(BuildContext context)async{
    if(validateField()){
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Please fill all required fields",
        style: TextStyle(color: Colors.red),),backgroundColor: Colors.white,));
      return null;
    }

    setLoading(true);

    try{
      final result = await services.postLogin(
        username : userController.text.trim(),
        password : passwordController.text.trim(),
      );
      print('Login result : $result');
      setLoading(false);

      final String? token = result["token"];
      if(token != null){
        final provider = Provider.of<TokenStoreProvider>(context, listen: false);
        await provider.saveToken(token.toString());
        print('Saved Token : $token');

        if(context.mounted){
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Login Successful",
            style: TextStyle(color: Colors.green),), backgroundColor: Colors.white,));
          Navigator.of(context).push(MaterialPageRoute(builder: (context)=> const ShowAllItemsView()));
        }
        userController.clear();
        passwordController.clear();
        return true;
      }else{
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Login Failed",
            style: TextStyle(color: Colors.red),), backgroundColor: Colors.white,));
        }
      }
      return false;
    }catch(e){
      print('Exceptionnnn : $e');
      setLoading(false);
      return null;
    }
  }

}