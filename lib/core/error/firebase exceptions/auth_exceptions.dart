String handleFirebaseAuthExceptions(String code) {
  switch (code) {
    case 'invalid-email':
      return 'The email address is badly formatted.';
    case 'user-disabled':
      return 'This user has been disabled.';
    case 'user-not-found':
      return 'No account found for this email.';
    case 'email-already-in-use':
      return 'This email is already in use.';

    case 'wrong-password':
    case 'invalid-credential':
      return 'Incorrect email or password.';

    case 'operation-not-allowed':
      return 'Email/password accounts are not enabled.';
    case 'weak-password':
      return 'The password is too weak.';
    case 'too-many-requests':
      return 'Too many attempts. Try again later.';

    case 'account-exists-with-different-credential':
      return 'Account exists with different credential.';
    case 'network-request-failed':
      return 'Network error. Check your connection.';
    case 'email-not-verified':
      return 'Email is not verified.';
    default:
      return 'An unexpected error occurred. Please try again.';
  }
}
