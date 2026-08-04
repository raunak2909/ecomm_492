import 'package:ecomm_492/data/remote/helpers/api_helper.dart';
import 'package:ecomm_492/domain/constants/app_urls.dart';
import 'package:ecomm_492/ui/dashboard/bloc/product_event.dart';
import 'package:ecomm_492/ui/dashboard/bloc/product_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState>{
  ApiHelper apiHelper;
  
  ProductBloc({required this.apiHelper}) : super(ProductInitialState()){
    
    on<GetAllProductEvent>((event, emit) async {
      
      emit(ProductLoadingState());
      
      try{
        
        dynamic data = await apiHelper.postAPI(url: AppUrls.URL_PRODUCTS);

        if(data["status"]){
          emit(ProductLoadedState());
        } else {
          emit(ProductErrorState(errorMsg: data["message"]));
        }

      } catch (e){
        emit(ProductErrorState(errorMsg: e.toString()));
      }
      
    });
  }
  
  
}