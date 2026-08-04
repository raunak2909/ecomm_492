import 'package:ecomm_492/data/remote/helpers/api_helper.dart';
import 'package:ecomm_492/domain/constants/app_constants.dart';
import 'package:ecomm_492/domain/constants/app_urls.dart';
import 'package:ecomm_492/ui/user_on_boarding/bloc/user_event.dart';
import 'package:ecomm_492/ui/user_on_boarding/bloc/user_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  ApiHelper apiHelper;

  UserBloc({required this.apiHelper}) : super(UserInitialState()) {
    on<LoginUserEvent>((event, emit) async {

      emit(UserLoadingState());

      try{
        dynamic data = await apiHelper.postAPI(
            url: AppUrls.URL_LOGIN,
            mBodyParams: {
          "email": event.email,
          "password": event.password
        }, isAuth: true);

        if(data["status"]){
          ///shared pref
          SharedPreferences prefs = await SharedPreferences.getInstance();
          prefs.setString(AppConstants.PREF_TOKEN_KEY, data["tokan"]);
          emit(UserSuccessState());
        } else {
          emit(UserFailureState(errorMsg: data["message"]));
        }

      } catch (e){
        emit(UserFailureState(errorMsg: e.toString()));
      }

    });

    on<RegisterUserEvent>((event, emit) async {
      emit(UserLoadingState());

      try {
        dynamic data = await apiHelper.postAPI(
          url: AppUrls.URL_SIGN_UP,
          mBodyParams: {
            "name": event.name,
            "mobile_number": event.mobilNo,
            "email": event.email,
            "password": event.password,
          },
            isAuth: true
        );

        if(data["status"]){
          emit(UserSuccessState());
          //shared pref
          //token
        } else {
          emit(UserFailureState(errorMsg: data["message"]));
        }
      } catch (e) {
        emit(UserFailureState(errorMsg: e.toString()));
      }
    });
  }
}
