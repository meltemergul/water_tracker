// lib/services/auth_service.dart
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fluttertoast/fluttertoast.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  User? getCurrentUser() => _auth.currentUser;

  Future<User?> registerUser(String email, String password, String name) async {
    try {
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      User? user = userCredential.user;
      if (user != null) {
        await _firestore.collection('users').doc(user.uid).set({
          'name': name,
          'email': email,
          'createdAt': FieldValue.serverTimestamp(),
          'lastLogin': FieldValue.serverTimestamp(),
        });
        Fluttertoast.showToast(msg: "Kayıt başarılı!");
        return user;
      }
    } catch (e) {
      Fluttertoast.showToast(msg: "Kayıt hatası: ${e.toString()}");
    }
    return null;
  }

  Future<User?> loginUser(String email, String password) async {
    try {
      UserCredential userCredential =
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      User? user = userCredential.user;
      if (user != null) {
        await _firestore.collection('users').doc(user.uid).update({
          'lastLogin': FieldValue.serverTimestamp(),
        });
        Fluttertoast.showToast(msg: "Giriş başarılı!");
        return user;
      }
    } catch (e) {
      Fluttertoast.showToast(msg: "Giriş hatası: ${e.toString()}");
    }
    return null;
  }

  Future<bool> resetPassword(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
      Fluttertoast.showToast(msg: "Şifre sıfırlama e-postası gönderildi!");
      return true;
    } catch (e) {
      Fluttertoast.showToast(msg: "Hata: ${e.toString()}");
      return false;
    }
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }
}
