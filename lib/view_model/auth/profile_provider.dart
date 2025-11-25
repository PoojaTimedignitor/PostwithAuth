

import 'package:dummy_provider/services/api_services.dart';
import 'package:flutter/cupertino.dart';
import '../../model/profile_model.dart';

class ProfileProvider extends ChangeNotifier{

  ProfileModel? _profile;
  bool _isLoading = false;

  ApiServices api = ApiServices();

 ProfileModel? get profile => _profile;
 bool get isLoading => _isLoading;

 setLoading(bool value){
   _isLoading = value;
   notifyListeners();
 }

 Future<void> fetchProfileData(BuildContext context)async{
   setLoading(true);
    final profileData = await api.getProfile(context);
      _profile = profileData;
      print('Profileeee : $profileData');
      setLoading(false);
 }

}