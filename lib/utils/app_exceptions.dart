class AppExceptions {
  static String getFirebaseAuthError(String code) {
    switch (code) {
      case 'user-not-found':
        return 'User not found';

      case 'wrong-password':
        return 'Incorrect password';

      case 'email-already-in-use':
        return 'Email already registered';

      case 'invalid-email':
        return 'Invalid email address';

      case 'weak-password':
        return 'Password is too weak';

      case 'network-request-failed':
        return 'No internet connection';

      default:
        return 'Something went wrong';
    }
  }
}
