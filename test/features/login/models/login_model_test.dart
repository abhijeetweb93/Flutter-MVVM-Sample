import 'package:flutter_test/flutter_test.dart';
import 'package:testflutter/features/login/models/login_model.dart';

void main() {
  group('LoginModel Tests', () {
    test('should create LoginModel with correct values', () {
      var model = LoginModel(
        email: 'test@example.com',
        password: 'password123',
      );

      expect(model.email, 'test@example.com');
      expect(model.password, 'password123');
    });

    test('should create LoginModel from JSON', () {
      final json = {
        'email': 'test@example.com',
        'password': 'password123',
        'token': 'abc123',
        'name': 'Test User',
      };

      final model = LoginModel.fromJson(json);

      expect(model.email, 'test@example.com');
      expect(model.password, 'password123');
      expect(model.token, 'abc123');
      expect(model.name, 'Test User');
    });

    test('should convert LoginModel to JSON', () {
      var model = LoginModel(
        email: 'test@example.com',
        password: 'password123',
      );

      final json = model.toJson();

      expect(json['email'], 'test@example.com');
      expect(json['password'], 'password123');
    });
  });

  group('UserModel Tests', () {
    test('should create UserModel with correct values', () {
      var model = UserModel(
        id: '1',
        name: 'Test User',
        email: 'test@example.com',
      );

      expect(model.id, '1');
      expect(model.name, 'Test User');
      expect(model.email, 'test@example.com');
    });

    test('should create UserModel from JSON', () {
      final json = {
        'id': '1',
        'name': 'Test User',
        'email': 'test@example.com',
      };

      final model = UserModel.fromJson(json);

      expect(model.id, '1');
      expect(model.name, 'Test User');
      expect(model.email, 'test@example.com');
    });

    test('should handle missing fields in JSON', () {
      final json = <String, dynamic>{};

      final model = UserModel.fromJson(json);

      expect(model.id, '');
      expect(model.name, '');
      expect(model.email, '');
    });
  });
}
