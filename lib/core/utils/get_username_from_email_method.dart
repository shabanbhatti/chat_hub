String getEmailName(String input) {
  int atIndex = input.indexOf('@');
  if (atIndex == -1) {
    // @ nahi mila, pura input return karo
    return input;
  }
  // @ se pehle ka part return karo
  return input.substring(0, atIndex);
}
