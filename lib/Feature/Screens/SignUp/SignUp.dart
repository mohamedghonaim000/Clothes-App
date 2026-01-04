import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:clothes/Core/Resources/Loading.dart';
import 'package:clothes/Core/Resources/MyColor.dart';
import 'package:clothes/Core/Resources/Snack_Bar.dart';
import 'package:clothes/Feature/Screens/Auth/SignIn/SignIn.dart';
import 'package:clothes/Feature/Screens/Auth/SignIn/auth_cubit.dart';
import 'package:clothes/Feature/Screens/Home/Home.dart';
import 'package:clothes/Feature/Screens/Nav/Nav.dart';
import 'package:clothes/Feature/Widgets/Custom_Pass.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUp extends StatelessWidget {
  const SignUp({super.key});

  @override
  Widget build(BuildContext context) {
    // Main scaffold for the SignUp screen
    return BlocProvider(
      create: (context) => AuthCubit(),
      child: Scaffold(
        body: BlocConsumer<AuthCubit , AuthState>(
          listener: (context, state) {
           if(state is signUpFailure){
             showSnakeBar(
                 msg: state.errMsg,
                 type: AnimatedSnackBarType.error,
                 context: context
             );
           }

           if(state is signUpSuccess){
             showSnakeBar(
                 msg: "Sign Up Succefully",
                 type: AnimatedSnackBarType.success,
                 context: context
             );
             Navigator.of(context).pushReplacement(
                 MaterialPageRoute(builder: (context)=>HomeNav())
             );
           }


          },
          builder: (context, state) {
            if(state is signUpLoading){
              return Loading();
            }
            final cubit = context.read<AuthCubit>();
            return SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                    horizontal: 18, vertical: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    const SizedBox(height: 40),

                    const Text(
                      "Create an account",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 29,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      "Let’s create your account.",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: Mycolor.secondry,
                      ),
                    ),

                    const SizedBox(height: 24),

                    const Text(
                      "Full Name",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    const SizedBox(height: 4),

                    TextFormField(
                      controller: cubit.userNameController,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: const Color(0xFFF3F3F3),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                              color: Colors.transparent),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: Mycolor.primaryColor,
                            width: 2,
                          ),
                        ),
                        hintText: "Enter your Full Name",
                        hintStyle: TextStyle(color: Mycolor.secondry),
                      ),
                    ),

                    const SizedBox(height: 16),

                    const Text(
                      "E-Mail",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    const SizedBox(height: 4),

                    TextFormField(
                      controller: cubit.emailController,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: const Color(0xFFF3F3F3),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                              color: Colors.transparent),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: Mycolor.primaryColor,
                            width: 2,
                          ),
                        ),
                        hintText: "Enter your E-Email",
                        hintStyle: TextStyle(color: Mycolor.secondry),
                      ),
                    ),

                    const SizedBox(height: 16),

                    const Text(
                      "Password",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    const SizedBox(height: 4),

                    CustomPass(hintText: "Enter your password" , controller: cubit.passwordController,),

                    const SizedBox(height: 16),

                    const Text(
                      "Confirm Password",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    const SizedBox(height: 4),

                    CustomPass(hintText: "Enter your password" , controller: cubit.confirmController,),

                    const SizedBox(height: 55),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                              cubit.SignUp();
                          }, // TODO: Add Sign Up logic
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Mycolor.primaryColor,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          "Sign Up",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 40),

                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 50, vertical: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Don't have an account?",
                            style: TextStyle(
                              color: Mycolor.secondry,
                              fontSize: 16,
                            ),
                          ),

                          GestureDetector(
                            onTap: () {
                              Navigator.of(context).push(
                                  MaterialPageRoute(
                                      builder: (context) => SignIn()
                                  )
                              );
                            },
                            child: Text(
                              " Sign In",
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
