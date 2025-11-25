import 'package:dummy_provider/services/api_services.dart';
import 'package:dummy_provider/view/home_view.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../view/categoris_view.dart';
import '../../view/show_all_items.dart';

class RegisterProvider extends ChangeNotifier{

  bool _isLoading = false;

  bool showNameError = false;
  bool showEmailError = false;
  bool showUsernameError = false;
  bool showPasswordError = false;

  ApiServices services = ApiServices();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _userNameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  get isLoading => _isLoading;

  TextEditingController get nameController => _nameController;
  TextEditingController get emailController => _emailController;
  TextEditingController get userController => _userNameController;
  TextEditingController get passwordController => _passwordController;


  void setLoading(bool value){
    _isLoading = value;
    notifyListeners();
  }

  Future<void> saveToken(String token)async{
     final pref = await SharedPreferences.getInstance();
     await pref.setString("auth", token);
     notifyListeners();
  }

  Future<String?> getToken()async{
    final pref = await SharedPreferences.getInstance();
    return pref.getString("auth");
  }


  Future<void> clearToken()async{
    final pref = await SharedPreferences.getInstance();
    await pref.remove("auth");
    notifyListeners();
  }


  bool validateField(){
    showNameError = nameController.text.trim().isEmpty;
    showEmailError = emailController.text.trim().isEmpty;
    showUsernameError = userController.text.trim().isEmpty;
    showPasswordError = passwordController.text.trim().isEmpty;
    notifyListeners();
    return (
      showNameError || showEmailError || showUsernameError || showPasswordError
    );
  }


  Future<bool?> fetchRegisterData(BuildContext context)async {
     if(validateField()){
       ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Please fill all required fields",
         style: TextStyle(color: Colors.red),),backgroundColor: Colors.white,));
        return null;
     }
     setLoading(true);

     try{
       final result = await services.postRegister(
         name : nameController.text.trim(),
         username : userController.text.trim(),
         email : emailController.text.trim(),
         password : passwordController.text.trim(),
       );
       print('Responseeeee : $result');
       setLoading(false);
       if (result == true) {
         if (context.mounted) {
           ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Registration Successful",
             style: TextStyle(color: Colors.green),), backgroundColor: Colors.white,));
           Navigator.of(context).push(MaterialPageRoute(builder: (context)=> const ShowAllItemsView()));
           // Navigator.of(context).push(MaterialPageRoute(builder: (context)=> const HomeView()));
         }
         nameController.clear();
         emailController.clear();
         userController.clear();
         passwordController.clear();
         return true;
       }else{
         if (context.mounted) {
           ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Register Failed",
             style: TextStyle(color: Colors.red),), backgroundColor: Colors.white,));
         }
           return false;
       }
     }catch(e){
       print('Exceptionnnn : $e');
       setLoading(false);
       return null;
     }
  }


}