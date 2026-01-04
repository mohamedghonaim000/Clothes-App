import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:clothes/Core/Resources/Loading.dart';
import 'package:clothes/Core/Resources/MyColor.dart';
import 'package:clothes/Core/Resources/Snack_Bar.dart';
import 'package:clothes/Feature/Screens/Details/details_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart' show BlocProvider, BlocConsumer;

class Details extends StatelessWidget {
  const Details({super.key, required this.id});
  final int id;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DetailsCubit()..getProductDetails(id),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: SizedBox.shrink(),
          title: const Text(
            "Details",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600, color: Colors.black),
          ),
          centerTitle: true,
        ),
        body: BlocConsumer<DetailsCubit, DetailsState>(
          listener: (context, state) {
            if (state is DetailsFailure) {
              showSnakeBar(
                  msg: state.Msg,
                  type: AnimatedSnackBarType.error,
                  context: context);
            }
          },
          builder: (context, state) {
            if (state is DetailsLoading) {
              return Loading();
            }
            if (state is DetailsSuccess) {
              return Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Center(
                            child: Image.network(
                              state.product.image ?? "",
                              height: 300,
                              fit: BoxFit.contain,
                            ),
                          ),
                          const SizedBox(height: 24),
                          Text(
                            state.product.title ?? "",
                            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              const Icon(Icons.star, color: Colors.orangeAccent),
                              const SizedBox(width: 4),
                              const Text("4.5/5", style: TextStyle(fontWeight: FontWeight.bold)),
                              const SizedBox(width: 8),
                              Text("(45 reviews)", style: TextStyle(color: Mycolor.secondry)),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            state.product.description ?? "",
                            style: TextStyle(color: Mycolor.secondry, fontSize: 16, height: 1.5),
                          ),
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ),

                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, -5),
                        ),
                      ],
                    ),
                    child: SafeArea(
                      child: Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text("Price", style: TextStyle(color: Mycolor.secondry)),
                              Text(
                                "\$${state.product.price}",
                                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                          const SizedBox(width: 20),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Mycolor.primaryColor,
                                padding: const EdgeInsets.symmetric(vertical: 16),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                elevation: 0,
                              ),
                              child: const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.shopping_bag_outlined, color: Colors.white),
                                  SizedBox(width: 8),
                                  Text(
                                    "Add To Cart",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }
}