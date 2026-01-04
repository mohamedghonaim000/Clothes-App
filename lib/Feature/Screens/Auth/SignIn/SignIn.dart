import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:clothes/Core/Resources/Loading.dart';
import 'package:clothes/Core/Resources/MyColor.dart';
import 'package:clothes/Core/Resources/Snack_Bar.dart';
import 'package:clothes/Feature/Screens/Auth/SignIn/auth_cubit.dart';
import 'package:clothes/Feature/Screens/Nav/Nav.dart';
import 'package:clothes/Feature/Screens/SignUp/SignUp.dart';
import 'package:clothes/Feature/Widgets/Custom_Pass.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignIn extends StatelessWidget {
  const SignIn({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthCubit(),
      child: Scaffold(
        body: BlocConsumer<AuthCubit, AuthState>(

          listener: (context, state) {
            if(state is LoginFailure){
              showSnakeBar(
                  msg: "log in Faild",
                  type: AnimatedSnackBarType.error,
                  context: context
              );
            }

            if(state is LoginSuccess){
              showSnakeBar(
                msg: "log in succses",
                type: AnimatedSnackBarType.success,
                context: context,
              );

              Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (context)=>HomeNav())
              );
            }
          },

          builder: (context, state) {
            final cubit =context.read<AuthCubit>();

            if(state is LoginLoading){
              return Loading();
            }

            return SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                    horizontal: 18, vertical: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    const SizedBox(height: 40),

                    const Text(
                      "Login To Your Account",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 29,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      "It's great to see you again.",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: Mycolor.secondry,
                      ),
                    ),

                    const SizedBox(height: 24),

                    const Text(
                      "User Name",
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

                        hintText: "Enter your email address",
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

                    CustomPass(hintText: "Enter your password", controller:cubit.passwordController ,),

                    const SizedBox(height: 55),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () =>cubit.Login(),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Mycolor.primaryColor,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          "Sign In",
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
                                      builder: (context) => SignUp()
                                  )
                              );
                            },
                            child: Text(
                              " Join",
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
