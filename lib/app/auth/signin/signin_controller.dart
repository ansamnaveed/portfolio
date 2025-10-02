import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:portfolio/helpers/app_snack.dart';
import 'package:portfolio/helpers/validators.dart';
import 'package:portfolio/routes/routes.dart';

class SigninController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    emailController.addListener(validateForm);
    passwordController.addListener(validateForm);
    auth.signOut();
  }

  void validateForm() {
    final emailValid = validateEmail(emailController.text) == null;
    final passwordValid = validatePassword(passwordController.text) == null;
    isFormValid.value = emailValid && passwordValid;
  }

  TextEditingController passwordController = TextEditingController();
  TextEditingController emailController = TextEditingController();

  RxBool loading = false.obs;
  RxBool googleLoading = false.obs;
  RxBool isFormValid = false.obs;
  RxBool showPassword = true.obs;

  void handleLogin() async {
    loading.value = true;
    try {
      final user = await loginWithEmailAndPassword(
        email: emailController.text,
        password: passwordController.text,
      );

      if (user != null) {
        loading.value = false;
      }
    } catch (e) {
      loading.value = false;
      print("Login failed: $e");
    }
  }

  final firestore = FirebaseFirestore.instance;
  void handleGoogleLogin() async {
    googleLoading.value = true;
    try {
      final user = await signInWithGoogle();
      if (user != null) {
        final userDoc = firestore.collection('users').doc(user.uid);
        final snapshot = await userDoc.get();
        if (!snapshot.exists) {
          await userDoc.set({
            'uid': user.uid,
            'email': user.email,
            'name': user.displayName ?? '',
            'photoUrl': user.photoURL ?? '',
            'createdAt': FieldValue.serverTimestamp(),
          });
        }
        // final emailsCollection = userDoc.collection('emails');
        // await emailsCollection.add({
        //   'email': emailController.text.trim(),
        //   'createdAt': FieldValue.serverTimestamp(),
        // });
        Get.offAllNamed(AppRoutes.dashboard);
        googleLoading.value = false;
      }
    } catch (e) {
      debugPrint("Google login failed: $e");
      googleLoading.value = false;
    }
  }

  final auth = FirebaseAuth.instance;
  Future<User?> signInWithGoogle() async {
    try {
      final googleSignIn = GoogleSignIn.instance;
      await googleSignIn.initialize();

      final account = await googleSignIn.authenticate();

      final authHeaders = await account.authorizationClient
          .authorizationHeaders(['email']);
      final accessToken = authHeaders?['Authorization']?.replaceFirst(
        'Bearer ',
        '',
      );

      final credential = GoogleAuthProvider.credential(
        idToken: account.authentication.idToken,
        accessToken: accessToken,
      );

      final userCredential = await auth.signInWithCredential(credential);
      return userCredential.user;
    } catch (e) {
      googleLoading(false);
      print("❌ Google sign-in failed: $e");
      return null;
    }
  }

  Future<User?> loginWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      UserCredential userCredential = await auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      User? user = userCredential.user;

      if (user != null) {
        if (!user.emailVerified) {
          Get.offNamed(
            AppRoutes.verification,
            arguments: {"email": email, "password": password},
          );
        } else {
          loading(false);
          await Get.offAllNamed(AppRoutes.dashboard);
        }
        debugPrint("✅ Login successful: ${user.uid}");
      }

      return user;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        debugPrint("❌ No user found for that email.");
        throw Exception("No user found for this email.");
      } else if (e.code == 'wrong-password') {
        debugPrint("❌ Wrong password provided.");
        throw Exception("Invalid password.");
      } else {
        showSnack(e.message ?? "Login failed.");
        throw Exception(e.message ?? "Login failed.");
      }
    } catch (e) {
      debugPrint("❌ General error: $e");
      throw Exception("Something went wrong. Please try again.");
    }
  }
}
