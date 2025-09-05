import 'package:flutter_test/flutter_test.dart';
import 'package:easychinese_app/presentation/providers/user_state.dart';
import 'package:easychinese_app/data/models/user/user.dart';

void main() {
  group('UserStateNotifier', () {
    late UserStateNotifier notifier;

    setUp(() {
      notifier = UserStateNotifier();
    });

    test('initial state is correct', () {
      expect(notifier.state.isAuthenticated, false);
      expect(notifier.state.isLoading, false);
      expect(notifier.state.currentUser, isNull);
      expect(notifier.state.error, isNull);
      expect(notifier.state.isGuest, false);
    });

    test('signIn updates state correctly', () async {
      await notifier.signIn('test@example.com', 'password');
      expect(notifier.state.isAuthenticated, true);
      expect(notifier.state.isLoading, false);
      expect(notifier.state.currentUser, isNotNull);
      expect(notifier.state.currentUser!.email, 'test@example.com');
      expect(notifier.state.isGuest, false);
      expect(notifier.state.error, isNull);
    });

    test('signOut resets state', () async {
      await notifier.signIn('test@example.com', 'password');
      await notifier.signOut();
      expect(notifier.state.isAuthenticated, false);
      expect(notifier.state.isLoading, false);
      expect(notifier.state.currentUser, isNull);
      expect(notifier.state.error, isNull);
      expect(notifier.state.isGuest, false);
    });

    test('continueAsGuest sets guest mode', () {
      notifier.continueAsGuest();
      expect(notifier.state.isGuest, true);
      expect(notifier.state.isAuthenticated, false);
      expect(notifier.state.currentUser, isNull);
    });

    test('updateUser updates currentUser', () {
      final user = User(
        id: '2',
        email: 'user2@example.com',
        name: 'User 2',
        isPremium: true,
      );
      notifier.updateUser(user);
      expect(notifier.state.currentUser, user);
    });

    test('clearError sets error to null', () async {
      notifier = UserStateNotifier();
      notifier.state = notifier.state.copyWith(error: 'Some error');
      notifier.clearError();
      expect(notifier.state.error, isNull);
    });
  });
}
