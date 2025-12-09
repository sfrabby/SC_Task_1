import 'dart:developer';

import 'package:flutter/material.dart';
import '../utils/Colors.dart';
import '../utils/CommonButton.dart';
import '../utils/Fonts.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  FocusNode emailFocusNode = FocusNode();
  FocusNode passwordFocusNode = FocusNode();
  final _formkey = GlobalKey<FormState>();


  ValueNotifier obsecurePassword = ValueNotifier(true);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: BgColor,
      appBar: AppBar(
        backgroundColor: primaryColor,
        title: Text("LogIN", style: TextStyle(color: Colors.white, fontFamily: TextFont2),),
        centerTitle: true,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Form(
            key: _formkey,
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Divider(color: Colors.grey, height: 6, thickness: 2),
                      SizedBox(height: 20),
                      Text(
                        "Welcome back! ",
                        style: TextStyle(
                          fontFamily: TextFont,
                          fontSize: 25,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        "Please inter your details to LogIn ",
                        style: TextStyle(fontFamily: TextFont),
                      ),
                      SizedBox(height: 20),
                      Text(
                        "Email Address",
                        style: TextStyle(fontFamily: TextFont, fontSize: 18),
                      ),
                      SizedBox(height: 10),
                      TextFormField(

                        cursorColor: primaryColor,

                        controller: emailController,
                        focusNode: emailFocusNode,
                        decoration: InputDecoration(
                          hintText: "Enter your email",
                          hintStyle: TextStyle(
                            fontFamily: TextFont,
                            color: Colors.grey,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide: BorderSide(
                              color: Colors.grey,
                              style: BorderStyle.solid,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            gapPadding: 10,
                            borderRadius: BorderRadius.circular(20),
                            borderSide: BorderSide(color: Colors.grey),
                          ),
                        ),
                        onFieldSubmitted: (v) {
                          FocusScope.of(
                            context,
                          ).requestFocus(passwordFocusNode);
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Please enter your email";
                          }

                          //email regex
                          final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

                          if (!emailRegex.hasMatch(value)) {
                            return "Please enter a valid email address";
                          }

                          return null;
                        },

                      ),
                      SizedBox(height: 20),
                      Text(
                        "Password",
                        style: TextStyle(fontFamily: TextFont, fontSize: 18),
                      ),
                      SizedBox(height: 10),
                      ValueListenableBuilder(
                        valueListenable: obsecurePassword,
                        builder: (context, value, child) {
                          return TextFormField(
                            cursorColor: primaryColor,
                            controller: passwordController,
                            focusNode: passwordFocusNode,
                            obscureText: value,
                            decoration: InputDecoration(
                              suffixIcon: GestureDetector(
                                onTap: () {
                                  obsecurePassword.value =
                                      !obsecurePassword.value;
                                },
                                child: value
                                    ? Icon(Icons.visibility_off)
                                    : Icon(Icons.visibility),
                              ),
                              hintText: "Enter your password",
                              hintStyle: TextStyle(
                                fontFamily: TextFont,
                                color: Colors.grey,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(20),
                                borderSide: BorderSide(
                                  color: Colors.grey,
                                  style: BorderStyle.solid,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                gapPadding: 10,
                                borderRadius: BorderRadius.circular(20),
                                borderSide: BorderSide(color: Colors.grey),
                              ),
                            ),
                            onFieldSubmitted: (v) {
                              FocusScope.of(
                                context,
                              ).requestFocus(passwordFocusNode);
                            },
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Enter your password";
                              }


                              if (value.length < 6) {
                                return "Password must be at least 6 characters";
                              }


                              if (!RegExp(r'[0-9]').hasMatch(value)) {
                                return "Password must contain at least one number";
                              }

                              if (!RegExp(r'[A-Z]').hasMatch(value)) {
                                return "Password must contain at least one uppercase letter";
                              }

                              return null;
                            },

                          );
                        },
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            "Forget Password?",
                            style: TextStyle(
                              fontFamily: TextFont,
                              color: primaryColor,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),

                     CommonButton(child: Text("Login", style: TextStyle(fontSize: 25, fontFamily: TextFont2),), onTap: (){
                       if(_formkey.currentState!.validate()){
                         log("From is valid");
                       }
                       else{
                         log("from is not valid");
                       }
                     }),

                      Center(
                        child: Text(
                          "or",
                          style: TextStyle(fontFamily: TextFont, fontSize: 20),
                        ),
                      ),
                      SizedBox(height: 20),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Don't have an account?",
                            style: TextStyle(fontFamily: TextFont),
                          ),
                          InkWell(
                            child: Text(
                              "Register",
                              style: TextStyle(
                                fontFamily: TextFont,
                                color: primaryColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

