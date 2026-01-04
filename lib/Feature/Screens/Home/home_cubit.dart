import 'package:clothes/Core/Network/Dio_Helper.dart';
import 'package:clothes/Core/Network/End_points.dart';
import 'package:clothes/Models/Product_Model.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());
  
  Future<void>  GetProducts () async{
    try{
       List<Response> response= await Future.wait([
        DioHelper.getRequest(endPoint: AppEndPoints.products),
         DioHelper.getRequest(endPoint: AppEndPoints.Category),

       ]
      ) ;
      if((response[0].statusCode == 200 || response[0].statusCode==201)&&
          (response[1].statusCode == 200 || response[1].statusCode==201)){
        final List productsJson = response[0].data;
        final List<String> categoryList = List<String>.from(response[1].data) ;
        List<Products> productsList = productsJson
            .map((json) => Products.fromJson(json))
            .toList();
        emit(HomeSuccess(productList: productsList, categoryList: categoryList));

      }else{
        emit(HomeFailure("errorr"));
      }

    }on DioException catch (e) {
      emit(HomeFailure(e.message ?? ""));
    }



  }
}
