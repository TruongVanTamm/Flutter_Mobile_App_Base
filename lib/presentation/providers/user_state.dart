import 'package:easychinese_app/data/models/user/user.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_state.freezed.dart';

@freezed
class UserState with _$UserState {
  const factory UserState({
    @Default(false) bool isAuthenticated,
    @Default(false) bool isLoading,
    User? currentUser,
    String? error,
    @Default(false) bool isGuest,
  }) = _UserState;
}

class UserStateNotifier extends StateNotifier<UserState> {
  UserStateNotifier() : super(const UserState());

  // Authentication methods
  Future<void> signIn(String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      await Future.delayed(const Duration(seconds: 1)); // Simulate API call

      // Mock user data
      final user = User(
        id: '1',
        email: email,
        name: 'Test User',
        isPremium: false,
      );

      state = state.copyWith(
        isAuthenticated: true,
        currentUser: user,
        isLoading: false,
        isGuest: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
        isAuthenticated: false,
      );
    }
  }

  Future<void> signOut() async {
    state = state.copyWith(isLoading: true);

    try {
      await Future.delayed(const Duration(milliseconds: 500));

      state = const UserState(); // Reset to initial state
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  void continueAsGuest() {
    state = state.copyWith(
      isGuest: true,
      isAuthenticated: false,
      currentUser: null,
    );
  }

  void updateUser(User user) {
    state = state.copyWith(currentUser: user);
  }

  void clearError() {
    state = state.copyWith(error: null);
  }
}

// Provider instances
final userStateProvider = StateNotifierProvider<UserStateNotifier, UserState>(
  (ref) => UserStateNotifier(),
);

// Derived providers for better performance
final isAuthenticatedProvider = Provider<bool>((ref) {
  return ref.watch(userStateProvider.select((state) => state.isAuthenticated));
});

final currentUserProvider = Provider<User?>((ref) {
  return ref.watch(userStateProvider.select((state) => state.currentUser));
});

final isLoadingProvider = Provider<bool>((ref) {
  return ref.watch(userStateProvider.select((state) => state.isLoading));
});
