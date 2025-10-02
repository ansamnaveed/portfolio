import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:portfolio/helpers/app_snack.dart';
import 'package:portfolio/helpers/validators.dart';
import 'package:portfolio/routes/routes.dart';

class SignupController extends GetxController {
  RxBool isFormValid = false.obs;
  RxBool showPassword = true.obs;
  RxBool showConfirmPassword = true.obs;
  RxBool loading = false.obs;

  TextEditingController emailController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

  final firestore = FirebaseFirestore.instance;
  final auth = FirebaseAuth.instance;

  @override
  void onInit() {
    super.onInit();
    emailController.addListener(validateForm);
    passwordController.addListener(validateForm);
    confirmPasswordController.addListener(validateForm);
    nameController.addListener(validateForm);
  }

  void validateForm() {
    final emailValid = validateEmail(emailController.text) == null;
    final nameValid = validateName(nameController.text) == null;
    final passwordValid = validatePassword(passwordController.text) == null;
    final confirmPasswordValid =
        validateConfirmPassword(
          passwordController.text,
          confirmPasswordController.text,
        ) ==
        null;

    isFormValid.value =
        emailValid && nameValid && passwordValid && confirmPasswordValid;
  }

  Future<void> handleSignup() async {
    loading.value = true;

    try {
      final user = await signup(
        email: emailController.text,
        password: passwordController.text,
      );

      if (user == null) {
        loading.value = false;
        showSnack("Signup failed, please try again.");
        return;
      }

      final userDoc = firestore.collection('users').doc(user.uid);
      final snapshot = await userDoc.get();

      if (!snapshot.exists) {
        await userDoc.set({
          'uid': user.uid,
          'email': emailController.text.trim(),
          'name': nameController.text.trim(),
          'photoUrl': user.photoURL ?? '',
          'createdAt': FieldValue.serverTimestamp(),
        });
      }

      // final emailsCollection = userDoc.collection('emails');

      // await emailsCollection.add({
      //   'email': emailController.text.trim(),
      //   'createdAt': FieldValue.serverTimestamp(),
      // });

      if (!user.emailVerified) {
        Get.offAllNamed(
          AppRoutes.verification,
          arguments: {
            "email": emailController.text.trim(),
            "password": passwordController.text.trim(),
          },
        );
      } else {
        Get.offAllNamed(AppRoutes.dashboard);
      }
    } on FirebaseAuthException catch (e) {
      showSnack("Signup failed: ${e.message}");
    } catch (e) {
      showSnack("Something went wrong. Please try again.");
    } finally {
      loading.value = false;
    }
  }

  Future<User?> signup({
    required String email,
    required String password,
  }) async {
    try {
      UserCredential userCredential = await auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      return userCredential.user;
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'email-already-in-use':
          showSnack("The account already exists for $email");
          break;
        case 'invalid-email':
          showSnack("Invalid email format: $email");
          break;
        case 'weak-password':
          showSnack("Weak password provided (min 6 characters).");
          break;
        default:
          showSnack("Signup error: ${e.message}");
      }
      return null;
    } catch (e) {
      showSnack("Unexpected error occurred.");
      return null;
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    nameController.dispose();
    super.onClose();
  }
}
