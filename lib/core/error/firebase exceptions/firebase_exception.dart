String handleFirebaseException(String code) {
  switch (code) {
    case 'permission-denied':
      return 'You don\'t have permission to perform this action.';
    case 'not-found':
      return 'Requested resource was not found.';
    case 'unavailable':
      return 'Firebase service is temporarily unavailable.';
    case 'object-not-found':
      return 'File not found in storage.';
    case 'unauthorized':
      return 'Unauthorized access.';
    default:
      return 'Unknown Firebase error occurred.';
  }
}
