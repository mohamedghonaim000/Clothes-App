import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:clothes/Core/Resources/Loading.dart';
import 'package:clothes/Core/Resources/MyColor.dart';
import 'package:clothes/Core/Resources/Snack_Bar.dart';
import 'package:clothes/Feature/Screens/Details/Details.dart';
import 'package:clothes/Feature/Screens/Home/home_cubit.dart';
import 'package:clothes/Feature/Widgets/Category_Btns.dart';
import 'package:clothes/Feature/Widgets/Product_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit()..GetProducts(),
      child: Scaffold(
        body: BlocConsumer<HomeCubit, HomeState>(
          listener: (context, state) {

            if(state is HomeFailure){
              showSnakeBar(
                  msg: state.errMsg,
                  type: AnimatedSnackBarType.error,
                  context: context
              );
            }
          },
          builder: (context, state) {
            if( state is HomeLoading){
              return Loading();
            }
            if(state is HomeSuccess){
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    const SizedBox(height: 59,),
                    const Text("Discover",
                      style: TextStyle(
                          fontSize: 32, fontWeight: FontWeight.w600),),
                    const SizedBox(height: 16,),
                    Row(
                      children: [
                        Expanded(
                          flex: 4,
                          child: TextFormField(
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: const Color(0xFFF3F3F3),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(color: Colors
                                    .transparent),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                  color: Mycolor.primaryColor,
                                  width: 2,
                                ),
                              ),
                              hintText: "Search",
                              prefixIcon: Icon(Icons.search_rounded),
                              hintStyle: TextStyle(color: Mycolor.secondry),
                            ),
                          ),
                        ),

                        SizedBox(width: 12),

                        Container(
                          height: 52,
                          width: 52,
                          decoration: BoxDecoration(
                            color: Mycolor.primaryColor,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            Icons.toc_rounded,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16,),
                    CategoryBtns(CategoryList: state.categoryList,),
                    SizedBox(height: 24,),
                    Expanded(
                      child: GridView.builder(
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                            childAspectRatio: 0.7,
                          ),
                          itemCount: state.productList.length,
                          itemBuilder: (context, index) {
                            return GestureDetector(
                              onTap: (){
                                Navigator.of(context).push(
                                  MaterialPageRoute(builder: (context) {
                                    return Details(id: state.productList[index].id!);
                                  },)
                                );
                              },
                              child: ProductItem(
                                image: state.productList[index].image??"",
                                name: state.productList[index].title??"",
                                price: state.productList[index].price??0,
                              ),
                            );
                          }),
                    )
                  ],
                ),
              );
            }
            else{
              return SizedBox();
            }

          },
        ),
      ),
    );
  }
}
