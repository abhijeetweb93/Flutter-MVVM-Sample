import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:testflutter/core/network/api_client.dart';
import 'package:testflutter/core/network/api_end_points.dart';
import 'package:testflutter/features/login/models/login_model.dart';
import 'package:testflutter/features/login/bloc/login_bloc.dart';
import 'package:testflutter/repositories/auth_repository.dart';

void main() {
  group("Login Bloc testing", () {
    late LoginBloc loginBloc;
    setUp(() {
      loginBloc = LoginBloc(authRepository: AuthRepository(apiClient: ApiClient(baseUrl: ApiEndpoints.baseUrl)));
    });

    test("Try Login", () {
      expect(loginBloc.state, LoginInitial());
    });

    blocTest<LoginBloc, LoginState>("Check Login",
        build: () => loginBloc,
        act: (bloc) => bloc.add(DoLoginEvent(email: "a@a.com", password: "pass")),
        expect: () => <LoginState>[LoginLoading(), LoginSuccess(UserModel(id: "1", email: "a@a.com", name: "Abhijeet"))],
    );

    blocTest<LoginBloc, LoginState>(
      "Login Error Test",
      build: () => loginBloc,
      act: (loginBloc) => loginBloc.add(DoLoginEvent(email: "abhijeet@a.com", password: "pass")),
      expect: () => <LoginState>[LoginLoading(), LoginError("error")],
    );
  });
}
