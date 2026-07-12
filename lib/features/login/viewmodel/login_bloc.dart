import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:testflutter/repositories/auth_repository.dart';

import '../models/login_model.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final AuthRepository _authRepository;

  LoginBloc({required AuthRepository authRepository}) :_authRepository = authRepository, super(LoginInitial()) {
    on<LoginEvent>((event, emit) {
      // TODO: implement event handler
    });

    on<DoLoginEvent>(_onLoginEvent);
  }


  Future<void> _onLoginEvent(DoLoginEvent event,Emitter<LoginState> emit)async {
    emit(LoginLoading());
    try{
      final  user= await _authRepository.login(email: event.email, password: event.password);
      emit(LoginSuccess(user as UserModel));
    }catch(e){
      emit(LoginError(e.toString()));
    }
  }

  @override
    Future<void> close() {
      // Dispose Controllers
      return super.close();
    }
}
