import 'package:bloc/bloc.dart';
import 'package:clothes/Core/Network/Dio_Helper.dart';
import 'package:clothes/Core/Network/End_points.dart';
import 'package:dio/dio.dart';
import 'package:meta/meta.dart';
import 'package:clothes/Models/Product_Model.dart';

part 'details_state.dart';

class DetailsCubit extends Cubit<DetailsState> {
  DetailsCubit() : super(DetailsInitial());

  Future<void> getProductDetails(int id) async {

    try {
      emit(DetailsLoading());
      Response response = await DioHelper.getRequest(
        endPoint: AppEndPoints.productDetails+id.toString(),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final productJson = response.data;
        final product = Products.fromJson(productJson);
        emit(DetailsSuccess(product));
      } else {
        emit(DetailsFailure("Failed to load product details"));
      }
    } on DioException catch (e) {
      emit(DetailsFailure(e.message ?? "Error occurred"));
    }
  }
}
