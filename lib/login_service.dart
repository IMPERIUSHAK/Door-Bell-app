import 'package:firebase_auth/firebase_auth.dart';
import 'dart:developer' as developer;

class LoginService {
  static final FirebaseAuth _auth = FirebaseAuth.instance;
  static User? currentUser;

  static Future<void> signIn(String email, String password,
      Function(bool, String?) onResult) async{
    try{
      final userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      currentUser = userCredential.user;
      onResult(true, null);
    } catch (e) {
      onResult(false, e.toString());
    }
  }

  static Future<void> createUser(String email, String password,
    Function(bool, String?) onResult) async{

    try{
      final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: email,
          password: password,
      );
      currentUser = credential.user;
      onResult(true, null);
    } catch(e){
      onResult(false, e.toString());
    }
  }
}