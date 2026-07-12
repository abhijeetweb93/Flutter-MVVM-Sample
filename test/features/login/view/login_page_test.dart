import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:testflutter/core/network/api_client.dart';
import 'package:testflutter/core/network/api_end_points.dart';
import 'package:testflutter/features/login/bloc/login_bloc.dart';
import 'package:testflutter/repositories/auth_repository.dart';

void main(){
  // testWidgets("Should render login screen", (tester) async {
  //   final bloc = LoginBloc(authRepository: AuthRepository(apiClient: ApiClient(baseUrl: ApiEndpoints.baseUrl)));
  //
  //   when(() => bloc.state).thenReturn(LoginInitial());
  //
  //   await tester.pumpWidget(createWidget(bloc));
  //
  //   expect(find.text("Welcome Back!"), findsOneWidget);
  //   expect(find.text("Sign In"), findsOneWidget);
  //
  //   expect(find.byType(TextFormField), findsNWidgets(2));
  // });
}