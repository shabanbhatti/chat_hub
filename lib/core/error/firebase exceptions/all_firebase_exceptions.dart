String handleAllFirebaseException(String code) {
  switch (code) {
    // Firestore
    case 'permission-denied':
      return 'You don\'t have permission to perform this action.';
    case 'not-found':
      return 'Requested resource was not found.';
    case 'unavailable':
      return 'Firebase service is temporarily unavailable.';
    case 'deadline-exceeded':
      return 'Request took too long. Try again later.';

    // Auth
    case 'invalid-argument':
      return 'Invalid argument provided.';
    case 'unauthenticated':
      return 'You need to login first.';
    case 'email-already-exists':
      return 'Email already exists.';
    case 'user-not-found':
      return 'User not found.';
    case 'wrong-password':
      return 'Incorrect password.';
    case 'too-many-requests':
      return 'Too many requests. Try again later.';

    // Storage
    case 'object-not-found':
      return 'Requested file not found in storage.';
    case 'unauthorized':
      return 'Unauthorized access.';

    // Cloud Functions
    case 'internal':
      return 'Internal server error.';
    case 'cancelled':
      return 'Operation cancelled.';
    case 'resource-exhausted':
      return 'Quota exceeded. Please try again later.';

    default:
      return 'Unknown Firebase error occurred.';
  }
}
